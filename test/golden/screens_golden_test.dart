@Tags(['golden'])
library;

import 'dart:io';

import 'package:flip_focus/core/theme/app_theme.dart';
import 'package:flip_focus/core/time/clock.dart';
import 'package:flip_focus/core/time/runs.dart';
import 'package:flip_focus/core/time/timer_hub.dart';
import 'package:flip_focus/core/time/timer_program.dart';
import 'package:flip_focus/data/models/focus_session.dart';
import 'package:flip_focus/data/models/timer_session.dart';
import 'package:flip_focus/data/repositories/activity_repository.dart';
import 'package:flip_focus/data/repositories/app_preferences_repository.dart';
import 'package:flip_focus/data/repositories/quick_presets_repository.dart';
import 'package:flip_focus/data/repositories/session_repository.dart';
import 'package:flip_focus/data/repositories/tags_repository.dart';
import 'package:flip_focus/data/repositories/toolkit_settings_repository.dart';
import 'package:flip_focus/data/services/screen_awake_service.dart';
import 'package:flip_focus/data/services/toolkit_feedback_service.dart';
import 'package:flip_focus/features/home/screens/home_screen.dart';
import 'package:flip_focus/features/session/session_launcher.dart';
import 'package:flip_focus/features/settings/screens/settings_screen.dart';
import 'package:flip_focus/features/stats/screens/stats_screen.dart';
import 'package:flip_focus/features/timers/screens/run_screen.dart';
import 'package:flip_focus/l10n/generated/app_localizations.dart';
import 'package:flip_focus/core/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Visual review matrix: key screens x light/dark x small phone/tablet,
/// rendered with the real Roboto and Material Icons fonts.
///
/// Not a regression gate (Stats depends on today's date):
///   flutter test test/golden --tags golden --run-skipped --update-goldens
Future<void> _loadFonts() async {
  final root = Platform.environment['FLUTTER_ROOT']!;
  final dir = '$root/bin/cache/artifacts/material_fonts';
  Future<ByteData> bytes(String file) async =>
      ByteData.sublistView(await File('$dir/$file').readAsBytes());
  final roboto = FontLoader('Roboto');
  for (final f in [
    'Roboto-Regular.ttf',
    'Roboto-Medium.ttf',
    'Roboto-Bold.ttf',
  ]) {
    roboto.addFont(bytes(f));
  }
  await roboto.load();
  final icons = FontLoader('MaterialIcons')
    ..addFont(bytes('MaterialIcons-Regular.otf'));
  await icons.load();
  AppTheme.debugFontFamily = 'Roboto';
}

const sizes = {
  'phone': (Size(360, 740), 2.0),
  'tablet': (Size(800, 1280), 1.5),
};
Map<String, ThemeData> get themes => {
  'light': AppTheme.signalLight,
  'dark': AppTheme.signalDark,
};

void main() {
  late FakeTimeSource time;

  setUpAll(_loadFonts);

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppPreferencesRepository.instance.initialize();
    await AppPreferencesRepository.instance.setNotificationsEnabled(false);
    AppPreferencesRepository.instance.flipModeEnabled = false;
    await QuickPresetsRepository.instance.initialize();
    await TagsRepository.instance.initialize();
    ToolkitSettingsRepository.instance.settings = ToolkitSettings();
    ActivityRepository.instance.resetForTest();
    ToolkitFeedbackService.instance.playOverride = (_) {};
    ScreenAwakeService.instance.override = (_) {};
    time = FakeTimeSource(DateTime(2026, 10, 31, 9, 41));
    TimerHub.instance = TimerHub(time: time);
  });

  tearDown(() => TimerHub.instance.stopTicker());

  Future<void> shoot(
    WidgetTester tester,
    String name,
    Widget Function() screen, {
    Duration settle = const Duration(milliseconds: 600),
  }) async {
    for (final MapEntry(key: sizeName, value: (size, dpr)) in sizes.entries) {
      for (final MapEntry(key: themeName, value: theme) in themes.entries) {
        tester.view.physicalSize = size * dpr;
        tester.view.devicePixelRatio = dpr;
        await tester.pumpWidget(
          MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: theme,
            locale: const Locale('ru'),
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: screen(),
          ),
        );
        await tester.pump(settle);
        await tester.pump(settle);
        // Let fades (e.g. full-focus controls) finish.
        await tester.pump(const Duration(milliseconds: 500));
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('goldens/${name}_${sizeName}_$themeName.png'),
        );
        await tester.pumpWidget(const SizedBox());
      }
    }
    tester.view.reset();
    TimerHub.instance.stopTicker();
    await tester.pump(const Duration(seconds: 5));
  }

  ProgramRun focusRun() => TimerHub.instance.startProgram(
    SessionLauncher.focusProgram(
      name: 'Фокус',
      focusMinutes: 25,
      breakMinutes: 5,
      cycles: 4,
    ),
    source: RunSource.focus,
    tag: 'Учёба',
    autoStart: false,
  );

  testWidgets('timer: ready', (tester) async {
    // A session that never started is discarded when its screen closes, so
    // each render gets a fresh one.
    await shoot(tester, 'timer_ready', () => RunScreen(runId: focusRun().id));
  });

  testWidgets('timer: running', (tester) async {
    final run = focusRun();
    TimerHub.instance.start(run.id);
    time.advance(const Duration(minutes: 7, seconds: 12));
    await shoot(tester, 'timer_running', () => RunScreen(runId: run.id));
  });

  testWidgets('timer: paused', (tester) async {
    final run = focusRun();
    TimerHub.instance.start(run.id);
    time.advance(const Duration(minutes: 7, seconds: 12));
    TimerHub.instance.pause(run.id);
    await shoot(tester, 'timer_paused', () => RunScreen(runId: run.id));
  });

  testWidgets('timer: break', (tester) async {
    final run = focusRun();
    TimerHub.instance.start(run.id);
    time.advance(const Duration(minutes: 26, seconds: 30));
    await TimerHub.instance.tick();
    await shoot(tester, 'timer_break', () => RunScreen(runId: run.id));
  });

  testWidgets('timer: finished', (tester) async {
    final run = TimerHub.instance.startProgram(
      TimerProgram.countdown(id: 'home', name: 'Таймер', seconds: 1500),
      source: RunSource.home,
    );
    time.advance(const Duration(minutes: 26));
    await TimerHub.instance.tick();
    await shoot(tester, 'timer_finished', () => RunScreen(runId: run.id));
  });

  testWidgets('timer: full focus', (tester) async {
    final run = focusRun();
    TimerHub.instance.start(run.id);
    time.advance(const Duration(minutes: 7, seconds: 12));
    await shoot(
      tester,
      'timer_fullfocus',
      () => FullscreenRunScreen(runId: run.id),
      // After the controls faded out: only the digits remain.
      settle: const Duration(seconds: 3, milliseconds: 500),
    );
  });

  testWidgets('home', (tester) async {
    await shoot(tester, 'home', () => const Scaffold(body: HomeScreen()));
  });

  testWidgets('settings', (tester) async {
    await shoot(tester, 'settings', () => const SettingsScreen());
  });

  testWidgets('stats', (tester) async {
    final repo = SessionRepository.instance;
    final now = DateTime.now();
    for (var d = 0; d < 6; d++) {
      final day = now.subtract(Duration(days: d, hours: 1));
      await repo.saveFocusSession(
        FocusSession(
          id: 'f$d',
          createdAt: day,
          endedAt: day.add(const Duration(minutes: 55)),
          focusSeconds: 1500,
          breakSeconds: 300,
          cyclesPlanned: 2,
          cyclesCompleted: d.isEven ? 2 : 1,
          totalFocusCompletedSeconds: (d.isEven ? 3000 : 1500) + d * 120,
          isFinished: d.isEven,
          tag: d.isEven ? 'Учёба' : 'Работа',
        ),
        mirrorToServer: false,
      );
      await repo.saveTimerSession(
        TimerSession(
          id: 't$d',
          createdAt: day,
          startedAt: day,
          endedAt: day.add(const Duration(minutes: 20)),
          plannedSeconds: 1200,
          completedSeconds: 1200,
          isFinished: true,
          sessionType: SessionType.timer,
        ),
        mirrorToServer: false,
      );
    }
    await shoot(tester, 'stats', () => const Scaffold(body: StatsScreen()));
  });
}
