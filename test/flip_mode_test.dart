import 'dart:async';
import 'dart:convert';

import 'package:stillpoint/core/time/clock.dart';
import 'package:stillpoint/core/time/runs.dart';
import 'package:stillpoint/core/time/timer_hub.dart';
import 'package:stillpoint/core/time/timer_program.dart';
import 'package:stillpoint/data/local/session_local_storage.dart';
import 'package:stillpoint/data/repositories/activity_repository.dart';
import 'package:stillpoint/data/repositories/app_preferences_repository.dart';
import 'package:stillpoint/data/repositories/toolkit_settings_repository.dart';
import 'package:stillpoint/data/services/flip_detector.dart';
import 'package:stillpoint/data/services/screen_awake_service.dart';
import 'package:stillpoint/data/services/toolkit_feedback_service.dart';
import 'package:stillpoint/features/timers/screens/run_screen.dart';
import 'package:stillpoint/features/timers/timer_hub_wiring.dart';
import 'package:stillpoint/l10n/generated/app_localizations.dart';
import 'package:stillpoint/core/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/ui.dart';

/// Flip mode on a Home session run in the shared engine: the same
/// scenarios the old fullscreen timer screen was tested with.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late StreamController<bool> flips;
  late FakeTimeSource time;
  late List<bool> wakelock;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppPreferencesRepository.instance.initialize();
    await AppPreferencesRepository.instance.setNotificationsEnabled(false);
    AppPreferencesRepository.instance.flipModeEnabled = true;
    ToolkitSettingsRepository.instance.settings = ToolkitSettings();
    ActivityRepository.instance.resetForTest();
    ToolkitFeedbackService.instance.playOverride = (_) {};
    wakelock = [];
    ScreenAwakeService.instance.override = wakelock.add;
    flips = StreamController<bool>.broadcast();
    FlipDetector.instance.debugStream = flips.stream;
    time = FakeTimeSource(DateTime(2026, 10, 19, 12));
    TimerHub.instance = TimerHub(time: time, effects: AppHubEffects());
  });

  tearDown(() async {
    TimerHub.instance.stopTicker();
    FlipDetector.instance.debugStream = null;
    ScreenAwakeService.instance.override = null;
    await flips.close();
  });

  /// A Home timer as SessionLauncher creates it in flip mode: not started.
  Future<ProgramRun> pumpSession(WidgetTester tester) async {
    usePhoneSurface(tester);
    final run = TimerHub.instance.startProgram(
      TimerProgram.countdown(id: 'home', name: 'Timer', seconds: 600),
      source: RunSource.home,
      tag: '@study',
      autoStart: false,
    );
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: Text('home')),
      ),
    );
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    unawaited(
      navigator.push(
        MaterialPageRoute<void>(builder: (_) => RunScreen(runId: run.id)),
      ),
    );
    await tester.pumpAndSettle();
    return run;
  }

  /// The hub's ticker is a real Timer: stop it before the test ends.
  void sessionTest(String name, Future<void> Function(WidgetTester) body) =>
      testWidgets(name, (tester) async {
        await body(tester);
        TimerHub.instance.stopTicker();
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 1));
      });

  Future<void> elapse(WidgetTester tester, Duration duration) async {
    time.advance(duration);
    await tester.pump(duration);
  }

  Future<void> flip(WidgetTester tester, {required bool down}) async {
    flips.add(down);
    await tester.pump();
    await tester.pump();
  }

  /// Face down and held there through the start countdown.
  Future<void> flipDownAndStart(WidgetTester tester) async {
    await flip(tester, down: true);
    await elapse(tester, const Duration(seconds: 3));
  }

  sessionTest('waits for a flip before starting, then starts face down', (
    tester,
  ) async {
    await pumpSession(tester);
    expect(find.text('Flip your phone face down'), findsOneWidget);
    // Flip mode needs the sensor, so the screen is held on regardless of
    // the "Keep screen awake" setting.
    expect(wakelock.last, isTrue);

    await elapse(tester, const Duration(seconds: 3));
    expect(findClock('10:00'), findsOneWidget);

    await flip(tester, down: true);
    expect(find.text('Starting in 3…'), findsOneWidget);
    await elapse(tester, const Duration(seconds: 1));
    expect(find.text('Starting in 2…'), findsOneWidget);
    await elapse(tester, const Duration(seconds: 2));
    expect(find.textContaining('Starting in'), findsNothing);
    expect(find.text('Flip your phone face down'), findsNothing);
    await elapse(tester, const Duration(seconds: 2));
    expect(findClock('09:58'), findsOneWidget);
  });

  sessionTest('lifting the phone during the start countdown cancels it', (
    tester,
  ) async {
    final run = await pumpSession(tester);
    await flip(tester, down: true);
    await elapse(tester, const Duration(seconds: 2));
    await flip(tester, down: false);
    await elapse(tester, const Duration(seconds: 5));
    expect(run.status, RunStatus.ready);
    expect(find.text('Flip your phone face down'), findsOneWidget);

    await flipDownAndStart(tester);
    expect(run.status, RunStatus.running);
  });

  sessionTest('leaving before the flip discards the session', (tester) async {
    final run = await pumpSession(tester);
    await elapse(tester, const Duration(seconds: 6));

    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    await navigator.maybePop();
    await tester.pumpAndSettle();

    expect(TimerHub.instance.byId(run.id), isNull);
    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getStringList(SessionLocalStorage.timerKey), isNull);
  });

  sessionTest('"Start without flipping" starts immediately', (tester) async {
    await pumpSession(tester);
    await tester.tap(find.text('Start without flipping'));
    await tester.pump();
    await elapse(tester, const Duration(seconds: 2));
    expect(findClock('09:58'), findsOneWidget);
  });

  sessionTest('picking up pauses and counts, flipping back resumes', (
    tester,
  ) async {
    final run = await pumpSession(tester);
    await flipDownAndStart(tester);
    await elapse(tester, const Duration(seconds: 5));

    await flip(tester, down: false);
    expect(find.text('Phone picked up'), findsOneWidget);
    expect(find.text('Pickups: 1'), findsOneWidget);
    await elapse(tester, const Duration(seconds: 10));
    expect(findClock('09:55'), findsOneWidget);

    await flip(tester, down: true);
    expect(find.text('Phone picked up'), findsNothing);
    await elapse(tester, const Duration(seconds: 1));
    expect(findClock('09:54'), findsOneWidget);

    // Second pickup, then stop from the picked-up screen.
    await flip(tester, down: false);
    expect(run.interruptions, 2);
    await tester.tap(find.text('Stop and save').hitTestable());
    await tester.pumpAndSettle();

    // Saved to the focus statistics exactly like the old screen did.
    final preferences = await SharedPreferences.getInstance();
    final saved = preferences.getStringList(SessionLocalStorage.timerKey)!;
    final session = jsonDecode(saved.single) as Map<String, dynamic>;
    expect(session['interruptions'], 2);
    expect(session['tag'], '@study');
    expect(session['isFinished'], isFalse);
    expect(session['completedSeconds'], 6);
    expect(session['plannedSeconds'], 600);
  });

  sessionTest('a manual pause is not undone by putting the phone down', (
    tester,
  ) async {
    await pumpSession(tester);
    await tester.tap(find.text('Start without flipping'));
    await tester.pump();

    await tester.tap(find.text('Pause'));
    await tester.pump();
    await elapse(tester, const Duration(seconds: 3));

    await flip(tester, down: true);
    await elapse(tester, const Duration(seconds: 3));
    expect(findClock('10:00'), findsOneWidget);
    expect(find.text('Phone picked up'), findsNothing);
  });

  sessionTest('picking up during a break does not interrupt', (tester) async {
    usePhoneSurface(tester);
    final run = TimerHub.instance.startProgram(
      TimerProgram.pomodoro(
        id: 'focus',
        name: 'Focus',
        workSeconds: 60,
        shortBreakSeconds: 60,
        longBreakSeconds: 0,
        sessionsBeforeLong: 2,
      ),
      source: RunSource.focus,
    );
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: RunScreen(runId: run.id),
      ),
    );
    await tester.pump();
    await flip(tester, down: true);
    await elapse(tester, const Duration(seconds: 70)); // into the break
    await flip(tester, down: false);
    expect(run.status, RunStatus.running);
    expect(run.interruptions, 0);
  });

  sessionTest('strict mode: back within the grace period keeps the session', (
    tester,
  ) async {
    AppPreferencesRepository.instance.strictModeEnabled = true;
    final run = await pumpSession(tester);
    expect(find.text('Strict mode'), findsOneWidget);
    await flipDownAndStart(tester);
    await elapse(tester, const Duration(seconds: 5));

    await flip(tester, down: false);
    expect(find.text('Put it back: 10 s'), findsOneWidget);
    expect(find.text('Resume').hitTestable(), findsNothing);
    await elapse(tester, const Duration(seconds: 4));
    expect(find.text('Put it back: 6 s'), findsOneWidget);

    await flip(tester, down: true);
    await elapse(tester, const Duration(seconds: 20));
    expect(run.status, RunStatus.running);
    expect(find.text('Session failed'), findsNothing);
    AppPreferencesRepository.instance.strictModeEnabled = false;
  });

  sessionTest('strict mode: staying picked up fails and keeps no time', (
    tester,
  ) async {
    AppPreferencesRepository.instance.strictModeEnabled = true;
    final run = await pumpSession(tester);
    await flipDownAndStart(tester);
    await elapse(tester, const Duration(seconds: 30));

    await flip(tester, down: false);
    for (var i = 0; i < 10; i++) {
      await elapse(tester, const Duration(seconds: 1));
    }
    await tester.pump();
    expect(find.text('Session failed'), findsOneWidget);
    expect(run.endReason, RunEndReason.failed);

    final preferences = await SharedPreferences.getInstance();
    final saved = preferences.getStringList(SessionLocalStorage.timerKey)!;
    final session = jsonDecode(saved.single) as Map<String, dynamic>;
    expect(session['completedSeconds'], 0);
    expect(session['isFinished'], isFalse);

    // "Start again": the same session, waiting for the flip.
    await tester.tap(find.text('Start again'));
    await tester.pumpAndSettle();
    expect(TimerHub.instance.byId(run.id), isNull);
    final fresh = TimerHub.instance.runs.single as ProgramRun;
    expect(fresh.status, RunStatus.ready);
    expect(fresh.tag, '@study');
    expect(find.text('Flip your phone face down'), findsOneWidget);
    AppPreferencesRepository.instance.strictModeEnabled = false;
  });

  sessionTest('with a background sensor the screen may turn off', (
    tester,
  ) async {
    FlipDetector.instance.debugWorksInBackground = true;
    addTearDown(() => FlipDetector.instance.debugWorksInBackground = null);
    await pumpSession(tester);
    expect(wakelock, isNot(contains(true)));
    await flipDownAndStart(tester);
    await elapse(tester, const Duration(seconds: 2));
    expect(findClock('09:58'), findsOneWidget);
  });
}
