import 'dart:convert';

import 'package:stillpoint/core/time/clock.dart';
import 'package:stillpoint/core/time/runs.dart';
import 'package:stillpoint/core/time/timer_hub.dart';
import 'package:stillpoint/core/time/timer_program.dart';
import 'package:stillpoint/data/local/session_local_storage.dart';
import 'package:stillpoint/data/models/completion_sound.dart';
import 'package:stillpoint/data/models/running_checkpoint.dart';
import 'package:stillpoint/data/repositories/activity_repository.dart';
import 'package:stillpoint/data/repositories/app_preferences_repository.dart';
import 'package:stillpoint/data/repositories/toolkit_settings_repository.dart';
import 'package:stillpoint/data/services/screen_awake_service.dart';
import 'package:stillpoint/data/services/toolkit_feedback_service.dart';
import 'package:stillpoint/features/session/checkpoint_migration.dart';
import 'package:stillpoint/features/session/session_launcher.dart';
import 'package:stillpoint/features/timers/timer_hub_wiring.dart';
import 'package:stillpoint/l10n/generated/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final l10n = lookupAppLocalizations(const Locale('en'));
  late FakeTimeSource time;
  late TimerHub hub;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppPreferencesRepository.instance.initialize();
    await AppPreferencesRepository.instance.setNotificationsEnabled(false);
    ToolkitSettingsRepository.instance.settings = ToolkitSettings();
    ActivityRepository.instance.resetForTest();
    ToolkitFeedbackService.instance.playOverride = (_) {};
    time = FakeTimeSource(DateTime(2026, 10, 31, 9));
    hub = TimerHub.instance = TimerHub(time: time, effects: AppHubEffects());
  });

  tearDown(() => hub.stopTicker());

  Future<Map<String, dynamic>> savedSession(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return jsonDecode(prefs.getStringList(key)!.single) as Map<String, dynamic>;
  }

  group('Focus as a program', () {
    test('runs the same sequence as the old focus screen', () {
      final p = SessionLauncher.focusProgram(
        name: 'Focus',
        focusMinutes: 25,
        breakMinutes: 5,
        cycles: 3,
      );
      final kinds = [
        for (var i = 0; i < p.stageCount!; i++) p.stageAt(i).stage.kind,
      ];
      // No break after the last focus block, no long break.
      expect(kinds, [
        StageKind.work,
        StageKind.rest,
        StageKind.work,
        StageKind.rest,
        StageKind.work,
      ]);
      expect(p.totalSeconds, 3 * 1500 + 2 * 300);
    });

    test('without breaks it is focus blocks back to back', () {
      final p = SessionLauncher.focusProgram(
        name: 'Focus',
        focusMinutes: 10,
        breakMinutes: 0,
        cycles: 2,
      );
      expect(p.stageCount, 2);
    });
  });

  group('Old checkpoints', () {
    final at = DateTime(2026, 10, 31, 8);

    test('a timer continues from its accumulated time', () {
      final c = RunningCheckpoint(
        type: CheckpointType.timer,
        startedAt: at,
        savedAt: at,
        wasRunning: false,
        plannedSeconds: 600,
        accumulatedSeconds: 125,
        tag: '@work',
        interruptions: 1,
      );
      final run = adoptCheckpoint(c, l10n);
      expect(run.status, RunStatus.paused);
      expect(run.source, RunSource.home);
      expect(run.tag, '@work');
      expect(run.interruptions, 1);
      expect(run.position(time).remainingSeconds, 475);
    });

    test('focus continues mid-break with prior cycles', () {
      final c = RunningCheckpoint(
        type: CheckpointType.focus,
        startedAt: at,
        savedAt: at,
        wasRunning: true,
        plannedSeconds: 1500,
        accumulatedSeconds: 1500,
        breakSeconds: 300,
        cyclesPlanned: 4,
        cyclesCompleted: 1,
        isBreakPhase: true,
        remainingInPhaseSeconds: 120,
      );
      expect(checkpointElapsed(c), const Duration(seconds: 1500 + 180));
      final run = adoptCheckpoint(c, l10n);
      final pos = run.position(time);
      expect(pos.stage.stage.kind, StageKind.rest);
      expect(pos.remainingSeconds, 120);
      // Nothing behind it is announced again.
      expect(run.processedIndex, 1);
      expect(run.status, RunStatus.running);
    });
  });

  group('History', () {
    test('a Home timer is saved to focus stats with tag and pickups', () async {
      final run = hub.startProgram(
        TimerProgram.countdown(id: 'home', name: 'Timer', seconds: 60),
        source: RunSource.home,
        tag: 'Reading',
      );
      time.advance(const Duration(seconds: 20));
      hub.addInterruption(run.id);
      await hub.finish(run.id);
      final s = await savedSession(SessionLocalStorage.timerKey);
      expect(s['id'], 'tk-${run.id}');
      expect(s['tag'], 'Reading');
      expect(s['interruptions'], 1);
      expect(s['completedSeconds'], 20);
      expect(s['isFinished'], isFalse);
    });

    test('"+5 min" extends the same session instead of a new one', () async {
      final run = hub.startProgram(
        TimerProgram.countdown(id: 'home', name: 'Timer', seconds: 60),
        source: RunSource.home,
      );
      time.advance(const Duration(seconds: 61));
      await hub.tick();
      expect(run.status, RunStatus.finished);
      hub.extend(run.id, 300);
      expect(run.status, RunStatus.running);
      expect(hub.runs, hasLength(1));
      time.advance(const Duration(seconds: 300));
      await hub.tick();
      final s = await savedSession(SessionLocalStorage.timerKey);
      expect(s['plannedSeconds'], 360);
      expect(s['isFinished'], isTrue);
    });

    test('a Focus session is saved with its label', () async {
      final run = hub.startProgram(
        SessionLauncher.focusProgram(
          name: 'Focus',
          focusMinutes: 1,
          breakMinutes: 1,
          cycles: 2,
        ),
        source: RunSource.focus,
        tag: 'English',
      );
      time.advance(const Duration(seconds: 30));
      await hub.finish(run.id);
      final s = await savedSession(SessionLocalStorage.focusKey);
      expect(s['tag'], 'English');
      expect(s['cyclesPlanned'], 2);
    });

    test('ordinary toolkit timers stay out of focus stats', () async {
      final run = hub.startProgram(
        TimerProgram.countdown(id: 'x', name: 'Eggs', seconds: 60),
      );
      time.advance(const Duration(seconds: 61));
      await hub.tick();
      expect(run.status, RunStatus.finished);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getStringList(SessionLocalStorage.timerKey), isNull);
    });
  });

  group('Restore', () {
    test('does not write when nothing changed', () async {
      final store = _CountingStore();
      final first = TimerHub(time: time, store: store);
      first.startProgram(
        TimerProgram.countdown(id: 'x', name: 'Tea', seconds: 600),
      );
      await Future<void>.delayed(Duration.zero);
      final writes = store.writes;
      final second = TimerHub(time: time, store: store);
      await second.restore();
      expect(store.writes, writes);
      first.stopTicker();
      second.stopTicker();
    });
  });

  group('Keep screen awake', () {
    late List<bool> calls;
    final owner = Object();

    setUp(() => ScreenAwakeService.instance.override = (on) => calls.add(on));
    tearDown(() async {
      await ScreenAwakeService.instance.release(owner);
      ScreenAwakeService.instance.override = null;
    });

    test('one setting for every timer screen', () async {
      calls = [];
      final prefs = AppPreferencesRepository.instance;
      await prefs.setKeepScreenAwakeEnabled(false);
      await ScreenAwakeService.instance.hold(owner);
      expect(ScreenAwakeService.instance.wanted, isFalse);
      await prefs.setKeepScreenAwakeEnabled(true);
      expect(ScreenAwakeService.instance.wanted, isTrue);
      await ScreenAwakeService.instance.release(owner);
      expect(ScreenAwakeService.instance.wanted, isFalse);
    });

    test('flip mode holds the screen even with the setting off', () async {
      calls = [];
      await AppPreferencesRepository.instance.setKeepScreenAwakeEnabled(false);
      await ScreenAwakeService.instance.hold(owner, force: true);
      expect(ScreenAwakeService.instance.wanted, isTrue);
    });
  });

  group('Sound', () {
    test('every timer finishes with the one finish sound', () async {
      await AppPreferencesRepository.instance.setCompletionSound(
        CompletionSound.calmChime,
      );
      for (final pack in SoundPack.values) {
        expect(
          ToolkitFeedbackService.assetFor(pack, ToolkitEvent.finish),
          CompletionSound.calmChime.assetPath,
        );
      }
      await AppPreferencesRepository.instance.setCompletionSound(
        CompletionSound.silent,
      );
      expect(
        ToolkitFeedbackService.assetFor(SoundPack.signal, ToolkitEvent.finish),
        isNull,
      );
    });

    test('new installs get Bloom and the Signal cues', () async {
      final fresh = AppPreferencesRepository();
      await fresh.initialize();
      expect(fresh.completionSound, CompletionSound.bloom);
      expect(ToolkitSettings().soundPack, SoundPack.signal);
      expect(
        ToolkitFeedbackService.assetFor(
          SoundPack.signal,
          ToolkitEvent.workStart,
        ),
        'audio/sig_work.wav',
      );
    });

    test('the vibration switch in Settings silences every haptic', () async {
      await AppPreferencesRepository.instance.setVibrationEnabled(false);
      for (final e in ToolkitEvent.values) {
        expect(ToolkitFeedbackService.vibrates(e), isFalse);
      }
      await AppPreferencesRepository.instance.setVibrationEnabled(true);
      expect(ToolkitFeedbackService.vibrates(ToolkitEvent.finish), isTrue);
    });
  });

  group('Theme after updating', () {
    test('new installs follow the system', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = AppPreferencesRepository();
      await prefs.initialize();
      expect(prefs.themeName, 'system');
    });

    test('existing users who never picked a theme keep Dark Grey', () async {
      SharedPreferences.setMockInitialValues({'last_timer_minutes': 25});
      final prefs = AppPreferencesRepository();
      await prefs.initialize();
      expect(prefs.themeName, 'darkGrey');
    });

    test('an explicit choice is kept', () async {
      SharedPreferences.setMockInitialValues({'app_theme': 'mint'});
      final prefs = AppPreferencesRepository();
      await prefs.initialize();
      expect(prefs.themeName, 'mint');
    });
  });
}

class _CountingStore extends MemoryRunStore {
  int writes = 0;

  @override
  Future<void> save(List<Map<String, dynamic>> runs) {
    writes++;
    return super.save(runs);
  }
}
