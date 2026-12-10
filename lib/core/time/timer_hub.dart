import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';

import '../utils/serial_queue.dart';
import 'clock.dart';
import 'runs.dart';
import 'timer_program.dart';

/// What the hub asks the outside world to do. Kept as a narrow interface so
/// the engine is testable without sound, notifications or storage plugins.
enum CueKind {
  /// Final-seconds tick (3, 2, 1).
  tick,
  warning,
  stageStart,
  finished,
}

class TimerCue {
  const TimerCue(this.kind, this.run, {this.stageKind});

  final CueKind kind;
  final ActiveRun run;

  /// For [CueKind.stageStart]: the stage that just began.
  final StageKind? stageKind;
}

/// One upcoming moment the system should alert about while the app is not
/// in the foreground.
class BackgroundAlert {
  const BackgroundAlert({
    required this.run,
    required this.at,
    required this.finishesRun,
    this.stage,
    this.nextBoundaryAt,
  });

  final ProgramRun run;
  final DateTime at;

  /// The stage that starts at [at]; null when the run finishes.
  final FlatStage? stage;
  final bool finishesRun;

  /// When the stage starting here ends, for a live countdown.
  final DateTime? nextBoundaryAt;
}

abstract class HubEffects {
  void cue(TimerCue cue);
  Future<void> recordHistory(ActiveRun run, TimeSource time);
  Future<void> scheduleBackgroundAlerts(
    List<ActiveRun> active,
    List<BackgroundAlert> alerts,
  );
  Future<void> cancelBackgroundAlerts();
}

abstract class RunStore {
  Future<List<Map<String, dynamic>>> load();
  Future<void> save(List<Map<String, dynamic>> runs);
}

class MemoryRunStore implements RunStore {
  List<Map<String, dynamic>> saved = [];

  @override
  Future<List<Map<String, dynamic>>> load() async => saved;

  @override
  Future<void> save(List<Map<String, dynamic>> runs) async => saved = runs;
}

class NoEffects implements HubEffects {
  final cues = <TimerCue>[];
  final recorded = <String>[];

  @override
  void cue(TimerCue cue) => cues.add(cue);

  @override
  Future<void> recordHistory(ActiveRun run, TimeSource time) async =>
      recorded.add(run.id);

  @override
  Future<void> scheduleBackgroundAlerts(
    List<ActiveRun> active,
    List<BackgroundAlert> alerts,
  ) async {}

  @override
  Future<void> cancelBackgroundAlerts() async {}
}

/// The single owner of every toolkit timer: countdowns, Pomodoro, intervals,
/// scenarios and stopwatches, any number at once, each independent.
///
/// * State changes go through methods here, are persisted immediately, and
///   are announced with [notifyListeners]. Screens never keep their own copy
///   of timer state, they only render [runs].
/// * Time is never counted by ticks: each run derives its position from its
///   [ElapsedTracker]. The internal ticker (only alive while something runs
///   and the app is visible) merely notices stage boundaries, warnings and
///   completion, each exactly once (the processed position is persisted).
/// * While the app is in background, the system shows alerts that were
///   scheduled on the way out (see [setForeground]).
class TimerHub extends ChangeNotifier {
  TimerHub({TimeSource? time, RunStore? store, HubEffects? effects})
    : time = time ?? SystemTimeSource(),
      _store = store ?? MemoryRunStore(),
      effects = effects ?? NoEffects();

  static TimerHub instance = TimerHub();

  final TimeSource time;
  final RunStore _store;
  HubEffects effects;

  /// A transition seen this late (after background, after a restore) is
  /// recorded but not announced: the system notification already did that.
  static const lateThreshold = Duration(seconds: 3);
  static const tickInterval = Duration(milliseconds: 200);
  static const lastSecondsCues = 3;
  static const maxRuns = 50;

  final List<ActiveRun> _runs = [];
  final _writes = SerialQueue();
  Timer? _ticker;
  bool _foreground = true;
  bool _restored = false;

  /// Final-seconds ticks already played, per run (not persisted: a missed
  /// tick after a restore is not worth replaying).
  final Map<String, int> _lastTick = {};

  List<ActiveRun> get runs => List.unmodifiable(_runs);
  bool get isRestored => _restored;

  ActiveRun? byId(String id) {
    for (final run in _runs) {
      if (run.id == id) return run;
    }
    return null;
  }

  Iterable<ProgramRun> get programRuns => _runs.whereType<ProgramRun>();
  Iterable<StopwatchRun> get stopwatches => _runs.whereType<StopwatchRun>();
  int get activeCount => _runs.where((r) => r.isActive).length;

  // ---------------------------------------------------------------- restore

  /// Loads persisted runs and catches up on whatever happened while the
  /// process was dead: finished timers are finished (and recorded) once,
  /// silently, and nothing already processed is processed again.
  Future<void> restore() async {
    if (_restored) return;
    _restored = true;
    final List<Map<String, dynamic>> saved;
    try {
      saved = await _store.load();
    } on Object {
      return;
    }
    for (final json in saved) {
      final run = ActiveRun.fromJson(json);
      if (run == null || byId(run.id) != null) continue;
      run.tracker.rebase(time);
      _runs.add(run);
    }
    var changed = await _process(quietAll: true);
    // A run that finished but whose history write was interrupted.
    for (final run in _runs) {
      if (run.status == RunStatus.finished && !run.historySaved) {
        await _record(run);
        changed = true;
      }
    }
    // Only write when catching up changed something: a second engine (e.g.
    // one started for a boot broadcast) must not overwrite what the UI
    // engine saved in the meantime with an older copy.
    if (changed) await _persist();
    _syncTicker();
    notifyListeners();
  }

  // ---------------------------------------------------------------- create

  String _newId() {
    final now = time.now().microsecondsSinceEpoch.toRadixString(36);
    final salt = math.Random().nextInt(1 << 20).toRadixString(36);
    return '$now$salt';
  }

  ProgramRun startProgram(
    TimerProgram program, {
    String? name,
    String? project,
    String? task,
    int color = 0,
    bool autoStart = true,
    RunSource source = RunSource.toolkit,
    String? tag,
  }) {
    _evictIfFull();
    final run = ProgramRun(
      id: _newId(),
      name: name ?? program.name,
      createdAt: time.now(),
      program: program,
      project: project,
      task: task,
      color: color,
      source: source,
      tag: tag,
    );
    _runs.add(run);
    if (autoStart) {
      _start(run);
    } else {
      _changed();
    }
    return run;
  }

  /// Takes over a session saved by the pre-1.3.1 Home / Focus screens:
  /// [elapsed] of [program] already happened. Stages before it are marked
  /// processed, so nothing is announced or recorded twice.
  ProgramRun adoptSession(
    TimerProgram program, {
    required Duration elapsed,
    required bool running,
    required RunSource source,
    required DateTime startedAt,
    String? name,
    String? tag,
    int interruptions = 0,
  }) {
    _evictIfFull();
    final run = ProgramRun(
      id: _newId(),
      name: name ?? program.name,
      createdAt: startedAt,
      program: program,
      source: source,
      tag: tag,
      interruptions: interruptions,
      startedAt: startedAt,
    );
    run.tracker.set(elapsed, time);
    run.processedIndex = run.cursor.locate(elapsed).index;
    if (running) {
      run.tracker.start(time);
      run.status = RunStatus.running;
    } else {
      run.status = RunStatus.paused;
    }
    _runs.add(run);
    _changed();
    return run;
  }

  StopwatchRun createStopwatch({String name = '', bool autoStart = false}) {
    _evictIfFull();
    final run = StopwatchRun(id: _newId(), name: name, createdAt: time.now());
    _runs.add(run);
    if (autoStart) {
      _start(run);
    } else {
      _changed();
    }
    return run;
  }

  /// Drops the oldest finished run when the list is full, so the hub (and
  /// the per-tick work) can't grow without bound.
  void _evictIfFull() {
    if (_runs.length < maxRuns) return;
    final index = _runs.indexWhere((r) => r.status == RunStatus.finished);
    if (index >= 0) {
      _runs.removeAt(index);
    } else {
      throw StateError('Too many timers');
    }
  }

  // ---------------------------------------------------------------- control

  void _start(ActiveRun run) {
    run.startedAt ??= time.now();
    run.tracker.start(time);
    run.status = RunStatus.running;
    _changed();
  }

  void start(String id) {
    final run = byId(id);
    if (run == null || run.status != RunStatus.ready) return;
    _start(run);
  }

  void pause(String id) {
    final run = byId(id);
    if (run == null || run.status != RunStatus.running) return;
    // Settle first: a timer that already ran out finishes, it doesn't pause.
    if (run is ProgramRun) {
      _processProgram(run, [], announce: false);
      if (run.status != RunStatus.running) {
        _changed();
        return;
      }
    }
    run.tracker.pause(time);
    run.status = RunStatus.paused;
    _changed();
  }

  void resume(String id) {
    final run = byId(id);
    if (run == null || run.status != RunStatus.paused) return;
    run.tracker.start(time);
    run.status = RunStatus.running;
    _changed();
  }

  void toggle(String id) {
    final run = byId(id);
    switch (run?.status) {
      case RunStatus.ready:
        start(id);
      case RunStatus.running:
        pause(id);
      case RunStatus.paused:
        resume(id);
      case RunStatus.waiting:
        next(id);
      case RunStatus.finished:
      case null:
        break;
    }
  }

  /// Back to the beginning. A run with real activity is recorded as
  /// stopped first and replaced by a fresh one, so history keeps it.
  Future<ActiveRun?> reset(String id) async {
    final index = _runs.indexWhere((r) => r.id == id);
    if (index < 0) return null;
    final old = _runs[index];
    if (old.startedAt != null &&
        old.status != RunStatus.finished &&
        old.tracker.elapsed(time) >= const Duration(seconds: 5)) {
      _endRun(old, RunEndReason.stopped);
      await _record(old);
    }
    final ActiveRun fresh = switch (old) {
      ProgramRun() => ProgramRun(
        id: _newId(),
        name: old.name,
        createdAt: time.now(),
        program: old.program,
        project: old.project,
        task: old.task,
        color: old.color,
      ),
      StopwatchRun() => StopwatchRun(
        id: _newId(),
        name: old.name,
        createdAt: time.now(),
        color: old.color,
      ),
    };
    _runs[index] = fresh;
    _lastTick.remove(old.id);
    _changed();
    return fresh;
  }

  /// Ends the run now and records it (completed if it had run out).
  Future<void> finish(String id) async {
    final run = byId(id);
    if (run == null || run.status == RunStatus.finished) return;
    if (run is ProgramRun) _processProgram(run, [], announce: false);
    if (run.status != RunStatus.finished) {
      _endRun(run, RunEndReason.stopped);
    }
    await _record(run);
    _changed();
  }

  /// Strict mode: ends the run as failed and records it.
  Future<void> fail(String id) async {
    final run = byId(id);
    if (run == null || run.status == RunStatus.finished) return;
    _endRun(run, RunEndReason.failed);
    await _record(run);
    _changed();
  }

  /// Removes the run. An unfinished run with activity is recorded first.
  Future<void> dismiss(String id) async {
    final run = byId(id);
    if (run == null) return;
    if (run.status != RunStatus.finished && run.startedAt != null) {
      await finish(id);
    }
    _runs.removeWhere((r) => r.id == id);
    _lastTick.remove(id);
    _changed();
  }

  /// Adds (or with a negative value removes) time to the current stage.
  /// Removing never ends the stage: at least one second is always left.
  void addTime(String id, int seconds) {
    final run = byId(id);
    if (run is! ProgramRun || run.status == RunStatus.finished) return;
    final pos = run.position(time);
    final current = run.extraSeconds[pos.index] ?? 0;
    var delta = seconds;
    if (delta < 0) {
      final maxRemovable = pos.stageRemaining.inSeconds - 1;
      delta = math.max(delta, -math.max(0, maxRemovable));
    }
    if (delta == 0) return;
    final base = run.program.stageAt(pos.index).stage.seconds;
    final total = (current + delta).clamp(
      1 - base,
      ProgramLimits.maxStageSeconds - base,
    );
    run.extraSeconds[pos.index] = total;
    if (run.status == RunStatus.waiting) {
      // Extending a stage that was waiting at its end resumes it.
      run.tracker.start(time);
      run.status = RunStatus.running;
    }
    // Warnings may apply again to the longer stage.
    final remainingAfter = pos.stageRemaining.inSeconds + delta;
    run.firedWarnings.removeWhere((w) => w < remainingAfter);
    _lastTick.remove(id);
    _changed();
  }

  /// A finished program gets [seconds] more on its last stage and runs on.
  /// The history entry (same id) is updated when it ends again.
  void extend(String id, int seconds) {
    final run = byId(id);
    if (run is! ProgramRun || run.status != RunStatus.finished) return;
    final count = run.program.stageCount;
    if (count == null || seconds <= 0) return;
    final last = count - 1;
    final ended = run.plannedLength() ?? Duration.zero;
    run.extraSeconds[last] = (run.extraSeconds[last] ?? 0) + seconds;
    run.tracker.set(ended, time);
    run.tracker.start(time);
    run.status = RunStatus.running;
    run.endedAt = null;
    run.endReason = null;
    run.historySaved = false;
    run.firedWarnings.clear();
    _lastTick.remove(id);
    _changed();
  }

  /// Starts the same program again as a new run.
  /// With [autoStart] false the new run waits (a flip session waits for the
  /// phone to go face down).
  ProgramRun? repeat(String id, {bool autoStart = true}) {
    final run = byId(id);
    if (run is! ProgramRun) return null;
    unawaited(dismiss(id));
    return startProgram(
      run.program,
      name: run.name,
      project: run.project,
      task: run.task,
      color: run.color,
      source: run.source,
      tag: run.tag,
      autoStart: autoStart,
    );
  }

  /// Jumps to the start of the next stage (or ends the run on the last).
  void skipStage(String id) {
    final run = byId(id);
    if (run is! ProgramRun || run.status == RunStatus.finished) return;
    if (run.status == RunStatus.waiting) return next(id);
    final pos = run.position(time);
    final count = run.program.stageCount;
    if (count != null && pos.index >= count - 1) {
      unawaited(finish(id));
      return;
    }
    final target = run.cursor.startOf(pos.index + 1);
    final elapsed = run.tracker.elapsed(time);
    run.skippedMs += (target - elapsed).inMilliseconds.clamp(0, 1 << 40);
    run.tracker.set(target, time);
    if (run.status == RunStatus.waiting) {
      run.tracker.start(time);
      run.status = RunStatus.running;
    }
    _processProgram(run, [], announce: false);
    _changed();
  }

  /// Continues a run waiting at a stage boundary.
  void next(String id) {
    final run = byId(id);
    if (run is! ProgramRun || run.status != RunStatus.waiting) return;
    final target = run.cursor.startOf(run.processedIndex + 1);
    run.tracker.set(target, time);
    run.tracker.start(time);
    run.status = RunStatus.running;
    run.processedIndex++;
    run.firedWarnings.clear();
    _lastTick.remove(id);
    final pos = run.position(time);
    effects.cue(
      TimerCue(CueKind.stageStart, run, stageKind: pos.stage.stage.kind),
    );
    _changed();
  }

  void lap(String id) {
    final run = byId(id);
    if (run is! StopwatchRun || run.status != RunStatus.running) return;
    if (run.laps.length >= StopwatchRun.maxLaps) return;
    final ms = run.tracker.elapsed(time).inMilliseconds;
    if (run.laps.isNotEmpty && ms <= run.laps.last) return;
    run.laps.add(ms);
    _changed();
  }

  /// Flip mode: the phone was picked up during focus.
  void addInterruption(String id) {
    final run = byId(id);
    if (run == null) return;
    run.interruptions++;
    _changed();
  }

  void rename(String id, String name) {
    final run = byId(id);
    if (run == null) return;
    final trimmed = name.trim();
    run.name = trimmed.length > ProgramLimits.maxNameLength
        ? trimmed.substring(0, ProgramLimits.maxNameLength)
        : trimmed;
    _changed();
  }

  void setColor(String id, int color) {
    final run = byId(id);
    if (run == null) return;
    run.color = color;
    _changed();
  }

  void reorder(int oldIndex, int newIndex) {
    if (oldIndex < 0 || oldIndex >= _runs.length) return;
    final run = _runs.removeAt(oldIndex);
    _runs.insert(newIndex.clamp(0, _runs.length), run);
    _changed();
  }

  /// Puts the runs with [ids] first, in that order; the rest follow in
  /// their current order.
  void setOrder(List<String> ids) {
    final position = {for (final (i, id) in ids.indexed) id: i};
    final ordered = [
      ..._runs.where((r) => position.containsKey(r.id)).toList()
        ..sort((a, b) => position[a.id]!.compareTo(position[b.id]!)),
      ..._runs.where((r) => !position.containsKey(r.id)),
    ];
    _runs
      ..clear()
      ..addAll(ordered);
    _changed();
  }

  /// Pauses everything running (e.g. "pause all" in active sessions).
  void pauseAll() {
    for (final run in List.of(_runs)) {
      if (run.status == RunStatus.running) pause(run.id);
    }
  }

  // ---------------------------------------------------------------- engine

  void _endRun(ActiveRun run, RunEndReason reason, {DateTime? at}) {
    run.tracker.pause(time);
    run.status = RunStatus.finished;
    run.endReason = reason;
    run.endedAt = at ?? time.now();
  }

  Future<void> _record(ActiveRun run) async {
    if (run.historySaved || run.startedAt == null) return;
    try {
      // Upserts by run id, so even a crash between this write and the
      // persisted historySaved flag can't create a duplicate.
      await effects.recordHistory(run, time);
      run.historySaved = true;
    } on Object {
      // Stays unsaved and is retried on the next restore.
    }
  }

  /// Advances one program run to "now". Collects cues instead of playing
  /// them so a tick with many simultaneous events plays one sound.
  void _processProgram(
    ProgramRun run,
    List<TimerCue> cues, {
    bool quiet = false,
    bool announce = true,
  }) {
    if (run.status != RunStatus.running) return;
    var pos = run.position(time);
    final late = quiet || pos.stageElapsed > lateThreshold;

    if (pos.index > run.processedIndex) {
      if (!run.program.autoAdvance) {
        // Hold at the end of the stage that just ended.
        final end =
            run.cursor.startOf(run.processedIndex) +
            run.cursor.lengthOf(run.processedIndex);
        run.tracker.pause(time);
        run.tracker.set(end, time);
        run.status = RunStatus.waiting;
        if (announce && !late) cues.add(TimerCue(CueKind.warning, run));
        return;
      }
      run.processedIndex = pos.index;
      run.firedWarnings.clear();
      _lastTick.remove(run.id);
      if (announce && !late && !pos.finished) {
        cues.add(
          TimerCue(CueKind.stageStart, run, stageKind: pos.stage.stage.kind),
        );
      }
    }

    if (pos.finished) {
      final overshoot =
          run.tracker.elapsed(time) - (pos.stageStart + pos.stageLength);
      run.tracker.set(pos.stageStart + pos.stageLength, time);
      _endRun(
        run,
        RunEndReason.completed,
        at: time.now().subtract(
          overshoot.isNegative ? Duration.zero : overshoot,
        ),
      );
      final finishedLate = quiet || overshoot > lateThreshold;
      if (announce && !finishedLate) cues.add(TimerCue(CueKind.finished, run));
      return;
    }

    pos = run.position(time);
    final remaining = pos.stageRemaining;
    for (final w in run.program.warnings) {
      if (run.firedWarnings.contains(w)) continue;
      if (pos.stageLength.inSeconds <= w) continue;
      if (remaining <= Duration(seconds: w)) {
        run.firedWarnings.add(w);
        if (announce && !quiet && remaining > Duration(seconds: w - 2)) {
          cues.add(TimerCue(CueKind.warning, run));
        }
      }
    }

    final secondsLeft = pos.remainingSeconds;
    if (!quiet &&
        announce &&
        secondsLeft <= lastSecondsCues &&
        secondsLeft > 0 &&
        pos.stageLength.inSeconds > lastSecondsCues * 2 &&
        _lastTick[run.id] != secondsLeft) {
      _lastTick[run.id] = secondsLeft;
      cues.add(TimerCue(CueKind.tick, run));
    }
  }

  /// One pass over every run. Returns true when persisted state changed.
  Future<bool> _process({bool quietAll = false}) async {
    final cues = <TimerCue>[];
    var changed = false;
    final finished = <ActiveRun>[];
    for (final run in List.of(_runs)) {
      if (run is! ProgramRun || run.status != RunStatus.running) continue;
      final before = (run.status, run.processedIndex, run.firedWarnings.length);
      _processProgram(run, cues, quiet: quietAll);
      if (run.status == RunStatus.finished) finished.add(run);
      if (before !=
          (run.status, run.processedIndex, run.firedWarnings.length)) {
        changed = true;
      }
    }
    for (final run in finished) {
      await _record(run);
    }
    if (cues.isNotEmpty) {
      // Simultaneous events: the most important one speaks for all.
      cues.sort((a, b) => b.kind.index.compareTo(a.kind.index));
      effects.cue(cues.first);
    }
    return changed;
  }

  /// Called by the ticker; public for tests.
  Future<void> tick() async {
    final changed = await _process();
    if (changed) {
      await _persist();
      _syncTicker();
    }
    notifyListeners();
  }

  // ---------------------------------------------------------------- lifecycle

  /// The app went to background (false) or came back (true). In background
  /// the ticker stops and the system takes over the alerts; on return the
  /// alerts are cancelled and anything that happened meanwhile is settled
  /// silently (its notification already went off).
  Future<void> setForeground(bool foreground) async {
    if (_foreground == foreground) return;
    _foreground = foreground;
    if (foreground) {
      await effects.cancelBackgroundAlerts();
      for (final run in _runs) {
        run.tracker.rebase(time);
      }
      final changed = await _process(quietAll: true);
      if (changed) await _persist();
      _syncTicker();
      notifyListeners();
    } else {
      _syncTicker();
      await _persist();
      final active = _runs.where((r) => r.status == RunStatus.running).toList();
      if (active.isEmpty) return;
      await effects.scheduleBackgroundAlerts(active, backgroundAlerts());
    }
  }

  /// Every future stage start / finish of running programs, soonest first.
  /// Programs without auto-advance only alert at the end of their current
  /// stage, since they wait there.
  List<BackgroundAlert> backgroundAlerts({
    int perRun = 20,
    Duration horizon = const Duration(hours: 24),
  }) {
    final now = time.now();
    final alerts = <BackgroundAlert>[];
    for (final run in programRuns) {
      if (run.status != RunStatus.running) continue;
      final pos = run.position(time);
      final count = run.program.stageCount;
      var at = now.add(pos.stageRemaining);
      var index = pos.index;
      for (var n = 0; n < perRun; n++) {
        if (at.difference(now) > horizon) break;
        final isLast = count != null && index >= count - 1;
        if (isLast || !run.program.autoAdvance) {
          alerts.add(
            BackgroundAlert(
              run: run,
              at: at,
              finishesRun: isLast,
              stage: isLast ? null : run.program.stageAt(index + 1),
            ),
          );
          break;
        }
        index++;
        final nextEnd = at.add(run.cursor.lengthOf(index));
        alerts.add(
          BackgroundAlert(
            run: run,
            at: at,
            finishesRun: false,
            stage: run.program.stageAt(index),
            nextBoundaryAt: nextEnd,
          ),
        );
        at = nextEnd;
      }
    }
    alerts.sort((a, b) => a.at.compareTo(b.at));
    return alerts;
  }

  // ---------------------------------------------------------------- internals

  void _changed() {
    unawaited(_persist());
    _syncTicker();
    notifyListeners();
  }

  Future<void> _persist() => _writes.run(() async {
    try {
      await _store.save([for (final run in _runs) run.toJson()]);
    } on Object {
      // Storage failure: the in-memory state stays authoritative and the
      // next change retries the write.
    }
  });

  void _syncTicker() {
    final needed =
        _foreground && programRuns.any((r) => r.status == RunStatus.running);
    if (needed && _ticker == null) {
      _ticker = Timer.periodic(tickInterval, (_) => unawaited(tick()));
    } else if (!needed && _ticker != null) {
      _ticker!.cancel();
      _ticker = null;
    }
  }

  @visibleForTesting
  void stopTicker() {
    _ticker?.cancel();
    _ticker = null;
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }
}
