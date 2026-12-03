import 'package:stillpoint/core/time/clock.dart';
import 'package:stillpoint/core/time/runs.dart';
import 'package:stillpoint/core/time/timer_hub.dart';
import 'package:stillpoint/core/time/timer_program.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late FakeTimeSource time;
  late MemoryRunStore store;
  late NoEffects effects;
  late TimerHub hub;

  TimerHub newHub() => TimerHub(time: time, store: store, effects: effects);

  setUp(() {
    time = FakeTimeSource(DateTime(2026, 10, 31, 12));
    store = MemoryRunStore();
    effects = NoEffects();
    hub = newHub();
  });

  tearDown(() => hub.stopTicker());

  TimerProgram countdown(int seconds, {List<int> warnings = const []}) =>
      TimerProgram.countdown(
        id: 'c$seconds',
        name: 'Tea',
        seconds: seconds,
        warnings: warnings,
      );

  Future<void> step(Duration by) async {
    time.advance(by);
    await hub.tick();
  }

  group('ElapsedTracker', () {
    test('ignores wall-clock jumps while the process lives', () {
      final tracker = ElapsedTracker()..start(time);
      time.advance(const Duration(seconds: 10));
      time.jumpWall(const Duration(hours: -3));
      expect(tracker.elapsed(time), const Duration(seconds: 10));
      time.jumpWall(const Duration(hours: 6));
      expect(tracker.elapsed(time), const Duration(seconds: 10));
    });

    test('uses wall clock across a restart, never going negative', () {
      final tracker = ElapsedTracker()..start(time);
      time.advance(const Duration(seconds: 5));
      final restored = ElapsedTracker.fromJson(tracker.toJson());
      time.restartProcess();
      time.jumpWall(const Duration(seconds: 20));
      restored.rebase(time);
      expect(restored.elapsed(time), const Duration(seconds: 25));

      final back = ElapsedTracker.fromJson(restored.toJson());
      time.restartProcess();
      time.jumpWall(const Duration(hours: -1));
      back.rebase(time);
      expect(back.elapsed(time), const Duration(seconds: 25));
    });
  });

  group('countdown', () {
    test('runs, pauses without counting, resumes and finishes once', () async {
      final run = hub.startProgram(countdown(60));
      await step(const Duration(seconds: 20));
      hub.pause(run.id);
      time.advance(const Duration(minutes: 10));
      expect(run.position(time).remainingSeconds, 40);
      hub.resume(run.id);
      await step(const Duration(seconds: 39));
      expect(run.status, RunStatus.running);
      await step(const Duration(seconds: 1));
      expect(run.status, RunStatus.finished);
      expect(run.endReason, RunEndReason.completed);
      await step(const Duration(seconds: 5));
      expect(effects.recorded, [run.id]);
      expect(
        effects.cues.where((c) => c.kind == CueKind.finished),
        hasLength(1),
      );
    });

    test('add and remove time; removing never ends the stage', () async {
      final run = hub.startProgram(countdown(60));
      await step(const Duration(seconds: 50));
      hub.addTime(run.id, 60);
      expect(run.position(time).remainingSeconds, 70);
      hub.addTime(run.id, -600);
      expect(run.position(time).remainingSeconds, 1);
      expect(run.status, RunStatus.running);
    });

    test('extends after finishing and re-records under the same id', () async {
      final run = hub.startProgram(countdown(10));
      await step(const Duration(seconds: 12));
      expect(run.status, RunStatus.finished);
      hub.extend(run.id, 30);
      expect(run.status, RunStatus.running);
      expect(run.position(time).remainingSeconds, 30);
      await step(const Duration(seconds: 30));
      expect(run.status, RunStatus.finished);
      expect(effects.recorded, [run.id, run.id]);
    });

    test('warnings fire once each, final seconds tick', () async {
      final run = hub.startProgram(countdown(120, warnings: [60, 10]));
      for (var i = 0; i < 120 * 5; i++) {
        await step(const Duration(milliseconds: 200));
      }
      expect(run.status, RunStatus.finished);
      expect(
        effects.cues.where((c) => c.kind == CueKind.warning),
        hasLength(2),
      );
      expect(effects.cues.where((c) => c.kind == CueKind.tick), hasLength(3));
    });

    test('repeat N times, and forever until stopped', () async {
      final three = hub.startProgram(
        countdown(10).copyWith(repeat: 3, id: 'r3'),
      );
      await step(const Duration(seconds: 25));
      expect(three.position(time).stage.cycle, 3);
      await step(const Duration(seconds: 5));
      expect(three.status, RunStatus.finished);

      final forever = hub.startProgram(countdown(10).copyWith(repeat: 0));
      await step(const Duration(hours: 5));
      expect(forever.status, RunStatus.running);
      expect(forever.position(time).stage.cycle, 1801);
      await hub.finish(forever.id);
      expect(forever.endReason, RunEndReason.stopped);
    });

    test('reset records real activity and starts a fresh run', () async {
      final run = hub.startProgram(countdown(60));
      await step(const Duration(seconds: 30));
      final fresh = await hub.reset(run.id);
      expect(effects.recorded, [run.id]);
      expect(fresh!.status, RunStatus.ready);
      expect(hub.runs.single.id, fresh.id);
    });
  });

  group('multi-timer', () {
    test('timers are independent', () async {
      final a = hub.startProgram(countdown(60));
      final b = hub.startProgram(countdown(60));
      final c = hub.startProgram(countdown(30));
      await step(const Duration(seconds: 10));
      hub.pause(b.id);
      await step(const Duration(seconds: 20));
      expect(c.status, RunStatus.finished);
      expect(a.position(time).remainingSeconds, 30);
      expect(b.position(time).remainingSeconds, 50);
      expect(b.status, RunStatus.paused);
      expect(effects.recorded, [c.id]);
    });

    test('simultaneous finish plays one cue, records both', () async {
      final a = hub.startProgram(countdown(30));
      final b = hub.startProgram(countdown(30));
      await step(const Duration(seconds: 30));
      expect(
        effects.cues.where((c) => c.kind == CueKind.finished),
        hasLength(1),
      );
      expect(effects.recorded, unorderedEquals([a.id, b.id]));
    });
  });

  group('restore after process death', () {
    test('finished-in-background is completed once, silently', () async {
      final run = hub.startProgram(countdown(600));
      await step(const Duration(seconds: 60));
      await hub.setForeground(false);
      hub.stopTicker();

      // Process killed; 20 minutes later the user opens the app.
      time.restartProcess();
      time.jumpWall(const Duration(minutes: 20));
      final again = newHub();
      await again.restore();
      final restored = again.byId(run.id)! as ProgramRun;
      expect(restored.status, RunStatus.finished);
      expect(restored.endedAt, DateTime(2026, 10, 31, 12, 10));
      expect(effects.recorded, [run.id]);
      expect(effects.cues.where((c) => c.kind == CueKind.finished), isEmpty);

      // A second launch must not finish or record it again.
      final third = newHub();
      await third.restore();
      expect(effects.recorded, [run.id]);
      third.stopTicker();
      again.stopTicker();
    });

    test('a running timer continues with the right remaining time', () async {
      final run = hub.startProgram(countdown(600));
      await step(const Duration(seconds: 100));
      hub.stopTicker();
      time.restartProcess();
      time.jumpWall(const Duration(seconds: 200));
      final again = newHub();
      await again.restore();
      final restored = again.byId(run.id)! as ProgramRun;
      expect(restored.status, RunStatus.running);
      expect(restored.position(time).remainingSeconds, 300);
      again.stopTicker();
    });

    test('corrupt entries are skipped, the rest survive', () async {
      hub.startProgram(countdown(60));
      await hub.tick();
      store.saved = [
        {'type': 'program', 'id': 'broken'},
        ...store.saved,
      ];
      final again = newHub();
      await again.restore();
      expect(again.runs, hasLength(1));
      again.stopTicker();
    });
  });

  group('pomodoro', () {
    final program = TimerProgram.pomodoro(
      id: 'p',
      name: 'Deep work',
      workSeconds: 25 * 60,
      shortBreakSeconds: 5 * 60,
      longBreakSeconds: 15 * 60,
      sessionsBeforeLong: 4,
      cycles: 1,
    );

    test('work, short breaks, then a long break', () {
      final kinds = [
        for (var i = 0; i < program.stageCount!; i++)
          program.stageAt(i).stage.kind,
      ];
      expect(kinds, [
        StageKind.work,
        StageKind.rest,
        StageKind.work,
        StageKind.rest,
        StageKind.work,
        StageKind.rest,
        StageKind.work,
        StageKind.longRest,
      ]);
      expect(program.totalSeconds, 4 * 25 * 60 + 3 * 5 * 60 + 15 * 60);
    });

    test('stage changes announce once; work time counts work only', () async {
      final run = hub.startProgram(program);
      await step(const Duration(minutes: 25));
      expect(run.position(time).stage.stage.kind, StageKind.rest);
      expect(
        effects.cues
            .where((c) => c.kind == CueKind.stageStart)
            .single
            .stageKind,
        StageKind.rest,
      );
      await step(const Duration(minutes: 7));
      expect(run.workSeconds(time), 27 * 60);
      expect(run.completedWorkStages(time), 1);
    });

    test('skip break jumps to work and is not counted as activity', () async {
      final run = hub.startProgram(program);
      await step(const Duration(minutes: 25, seconds: 30));
      hub.skipStage(run.id);
      expect(run.position(time).stage.stage.kind, StageKind.work);
      expect(run.activeTime(time), const Duration(minutes: 25, seconds: 30));
    });

    test('without auto-advance it waits at the boundary', () async {
      final run = hub.startProgram(program.copyWith(autoAdvance: false));
      await step(const Duration(minutes: 30));
      expect(run.status, RunStatus.waiting);
      expect(run.position(time).index, 0);
      expect(run.position(time).remainingSeconds, 0);
      hub.next(run.id);
      expect(run.status, RunStatus.running);
      expect(run.position(time).stage.stage.kind, StageKind.rest);
      expect(run.position(time).remainingSeconds, 5 * 60);
    });
  });

  group('interval programs', () {
    final hiit = TimerProgram(
      id: 'h',
      name: 'HIIT',
      mode: TimerMode.interval,
      blocks: const [
        StageBlock(
          stages: [TimerStage(name: '', kind: StageKind.prepare, seconds: 120)],
        ),
        StageBlock(
          repeat: 10,
          stages: [
            TimerStage(name: 'Burpees', kind: StageKind.work, seconds: 40),
            TimerStage(name: '', kind: StageKind.rest, seconds: 20),
          ],
        ),
        StageBlock(
          stages: [
            TimerStage(name: '', kind: StageKind.cooldown, seconds: 180),
          ],
        ),
      ],
    );

    test('flattens blocks with rounds', () {
      expect(hiit.stageCount, 22);
      expect(hiit.totalSeconds, 120 + 600 + 180);
      final fifth = hiit.stageAt(1 + 2 * 4);
      expect(fifth.stage.name, 'Burpees');
      expect(fifth.round, 5);
      expect(fifth.roundsInBlock, 10);
    });

    test('background alerts cover every boundary in order', () async {
      hub.startProgram(hiit);
      await step(const Duration(seconds: 30));
      final alerts = hub.backgroundAlerts(perRun: 100);
      expect(alerts, hasLength(22));
      expect(alerts.first.at, time.now().add(const Duration(seconds: 90)));
      expect(alerts.last.finishesRun, isTrue);
      expect(alerts.last.at, time.now().add(const Duration(seconds: 870)));
    });

    test('JSON round-trips and rejects out-of-range values', () {
      expect(TimerProgram.fromJson(hiit.toJson()).totalSeconds, 900);
      final bad = hiit.toJson()
        ..['blocks'] = [
          {
            'repeat': 1,
            'stages': [
              {'name': 'x', 'kind': 'work', 'seconds': -5},
            ],
          },
        ];
      expect(() => TimerProgram.fromJson(bad), throwsFormatException);
      final huge = hiit.toJson()..['repeat'] = 100000;
      expect(() => TimerProgram.fromJson(huge), throwsFormatException);
    });
  });

  group('stopwatch', () {
    test('laps and lap statistics', () async {
      final sw = hub.createStopwatch(autoStart: true);
      time.advance(const Duration(seconds: 10));
      hub.lap(sw.id);
      time.advance(const Duration(seconds: 8));
      hub.lap(sw.id);
      time.advance(const Duration(seconds: 12));
      hub.lap(sw.id);
      final stats = LapStats(sw.laps);
      expect(stats.durations, [10000, 8000, 12000]);
      expect(stats.best, 8000);
      expect(stats.worst, 12000);
      expect(stats.average, 10000);
      expect(stats.deltaOf(1), -2000);
      hub.pause(sw.id);
      time.advance(const Duration(minutes: 1));
      expect(sw.tracker.elapsed(time), const Duration(seconds: 30));
    });
  });
}
