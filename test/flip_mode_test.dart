import 'dart:async';
import 'dart:convert';

import 'package:flip_focus/core/time/clock.dart';
import 'package:flip_focus/core/time/runs.dart';
import 'package:flip_focus/core/time/timer_hub.dart';
import 'package:flip_focus/core/time/timer_program.dart';
import 'package:flip_focus/data/local/session_local_storage.dart';
import 'package:flip_focus/data/repositories/activity_repository.dart';
import 'package:flip_focus/data/repositories/app_preferences_repository.dart';
import 'package:flip_focus/data/repositories/toolkit_settings_repository.dart';
import 'package:flip_focus/data/services/flip_detector.dart';
import 'package:flip_focus/data/services/screen_awake_service.dart';
import 'package:flip_focus/data/services/toolkit_feedback_service.dart';
import 'package:flip_focus/features/timers/screens/run_screen.dart';
import 'package:flip_focus/features/timers/timer_hub_wiring.dart';
import 'package:flip_focus/l10n/generated/app_localizations.dart';
import 'package:flip_focus/core/l10n/l10n.dart';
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
    expect(find.text('Flip your phone face down'), findsNothing);
    await elapse(tester, const Duration(seconds: 2));
    expect(findClock('09:58'), findsOneWidget);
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
    await flip(tester, down: true);
    await elapse(tester, const Duration(seconds: 5));

    await flip(tester, down: false);
    expect(find.text('Phone picked up'), findsOneWidget);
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
}
