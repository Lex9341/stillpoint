@Tags(['store'])
library;

import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stillpoint/core/l10n/l10n.dart';
import 'package:stillpoint/core/routing/app_shell.dart';
import 'package:stillpoint/core/theme/app_theme.dart';
import 'package:stillpoint/core/time/clock.dart';
import 'package:stillpoint/core/time/runs.dart';
import 'package:stillpoint/core/time/timer_hub.dart';
import 'package:stillpoint/data/models/ambient_sound.dart';
import 'package:stillpoint/data/models/focus_session.dart';
import 'package:stillpoint/data/models/timer_session.dart';
import 'package:stillpoint/data/repositories/activity_repository.dart';
import 'package:stillpoint/data/repositories/app_preferences_repository.dart';
import 'package:stillpoint/data/repositories/billing_repository.dart';
import 'package:stillpoint/data/repositories/quick_presets_repository.dart';
import 'package:stillpoint/data/repositories/session_repository.dart';
import 'package:stillpoint/data/repositories/tags_repository.dart';
import 'package:stillpoint/data/repositories/toolkit_settings_repository.dart';
import 'package:stillpoint/data/services/ambient_sound_service.dart';
import 'package:stillpoint/data/services/flip_detector.dart';
import 'package:stillpoint/data/services/screen_awake_service.dart';
import 'package:stillpoint/data/services/toolkit_feedback_service.dart';
import 'package:stillpoint/features/session/session_launcher.dart';
import 'package:stillpoint/features/settings/screens/settings_screen.dart';
import 'package:stillpoint/features/timers/screens/run_screen.dart';
import 'package:stillpoint/l10n/generated/app_localizations.dart';

/// Google Play phone screenshots, every app language, 1080x1920, raw (no
/// captions; store/make_store_assets.py adds those). Not part of the normal
/// test run:
///   flutter test test/store --tags store --run-skipped --update-goldens
/// Output: `store/raw/<locale>/<n>.png`
Future<void> _loadFonts() async {
  final root = Platform.environment['FLUTTER_ROOT']!;
  final dir = '$root/bin/cache/artifacts/material_fonts';
  Future<ByteData> file(String path) async =>
      ByteData.sublistView(await File(path).readAsBytes());
  final roboto = FontLoader('Roboto');
  for (final f in [
    'Roboto-Regular.ttf',
    'Roboto-Medium.ttf',
    'Roboto-Bold.ttf',
  ]) {
    roboto.addFont(file('$dir/$f'));
  }
  await roboto.load();
  await (FontLoader(
    'MaterialIcons',
  )..addFont(file('$dir/MaterialIcons-Regular.otf'))).load();
  final deva = FontLoader('NotoDeva');
  for (final w in ['Regular', 'Medium', 'Bold']) {
    deva.addFont(file('/usr/share/fonts/noto/NotoSansDevanagari-$w.ttf'));
  }
  await deva.load();
  final home = Platform.environment['HOME']!;
  await (FontLoader('NotoCJK')..addFont(
        file('$home/.local/share/fonts/NotoSansCJK/NotoSansCJK-Regular.ttc'),
      ))
      .load();
  AppTheme.debugFontFamily = 'Roboto';
  AppTheme.debugFontFamilyFallback = ['NotoDeva', 'NotoCJK'];
}

const locales = [
  'en',
  'ru',
  'de',
  'es',
  'fr',
  'pt',
  'tr',
  'id',
  'hi',
  'uz',
  'zh',
];
const _size = Size(1080 / 2.625, 1920 / 2.625);

void main() {
  late FakeTimeSource time;
  late StreamController<bool> flips;

  setUpAll(_loadFonts);

  setUp(() async {
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockStreamHandler(
      const EventChannel('home_widget/updates'),
      MockStreamHandler.inline(onListen: (_, _) {}),
    );
    messenger.setMockMethodCallHandler(
      const MethodChannel('home_widget'),
      (_) async => null,
    );
    SharedPreferences.setMockInitialValues({
      // Skip the first-run achievement and exact-alarm prompts.
      'exact_alarm_prompt_shown': true,
    });
    await AppPreferencesRepository.instance.initialize();
    await AppPreferencesRepository.instance.setNotificationsEnabled(false);
    await AppPreferencesRepository.instance.setDailyGoalMinutes(90);
    await QuickPresetsRepository.instance.initialize();
    await TagsRepository.instance.initialize();
    ToolkitSettingsRepository.instance.settings = ToolkitSettings();
    ActivityRepository.instance.resetForTest();
    ToolkitFeedbackService.instance.playOverride = (_) {};
    ScreenAwakeService.instance.override = (_) {};
    AmbientSoundService.instance.override = (_) {};
    flips = StreamController<bool>.broadcast();
    FlipDetector.instance.debugStream = flips.stream;
    FlipDetector.instance.debugWorksInBackground = true;
    BillingRepository.instance.hasVip = true;
    SessionRepository.instance.streakFreezes = () => true;
    final now = DateTime.now();
    time = FakeTimeSource(DateTime(now.year, now.month, now.day, 9, 41));
    TimerHub.instance = TimerHub(time: time);
    await _seedHistory();
  });

  tearDown(() async {
    TimerHub.instance.stopTicker();
    FlipDetector.instance.debugStream = null;
    FlipDetector.instance.debugWorksInBackground = null;
    await flips.close();
  });

  Future<void> pumpApp(WidgetTester tester, String locale, Widget home) async {
    tester.view.physicalSize = _size * 2.625;
    tester.view.devicePixelRatio = 2.625;
    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.signalDark,
        locale: Locale(locale),
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: home,
      ),
    );
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump(const Duration(milliseconds: 600));
  }

  Future<void> save(WidgetTester tester, String locale, int n) async {
    await tester.pump(const Duration(milliseconds: 500));
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../../store/raw/$locale/$n.png'),
    );
  }

  Future<void> finish(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    TimerHub.instance.stopTicker();
    await tester.pump(const Duration(seconds: 5));
    tester.view.reset();
  }

  ProgramRun focusRun(String locale) => TimerHub.instance.startProgram(
    SessionLauncher.focusProgram(
      name: lookupAppLocalizations(Locale(locale)).focus,
      focusMinutes: 25,
      breakMinutes: 5,
      cycles: 4,
    ),
    source: RunSource.focus,
    tag: '@study',
    autoStart: false,
  );

  for (final locale in locales) {
    testWidgets('$locale 1 running focus', (tester) async {
      AppPreferencesRepository.instance.flipModeEnabled = false;
      final run = focusRun(locale);
      TimerHub.instance.start(run.id);
      time.advance(const Duration(minutes: 7, seconds: 12));
      await pumpApp(tester, locale, RunScreen(runId: run.id));
      await save(tester, locale, 1);
      await finish(tester);
    });

    testWidgets('$locale 2 strict mode countdown', (tester) async {
      AppPreferencesRepository.instance.flipModeEnabled = true;
      AppPreferencesRepository.instance.strictModeEnabled = true;
      final run = focusRun(locale);
      await pumpApp(tester, locale, RunScreen(runId: run.id));
      flips.add(true);
      await tester.pump();
      // Held face down through the start countdown.
      await tester.pump(const Duration(seconds: 3));
      time.advance(const Duration(minutes: 12));
      await tester.pump(const Duration(seconds: 1));
      flips.add(false);
      await tester.pump();
      await tester.pump(const Duration(seconds: 3));
      await save(tester, locale, 2);
      AppPreferencesRepository.instance.strictModeEnabled = false;
      await finish(tester);
    });

    testWidgets('$locale 3 home', (tester) async {
      await pumpApp(tester, locale, const AppShell());
      await tester.pump(const Duration(seconds: 1));
      await save(tester, locale, 3);
      await finish(tester);
    });

    testWidgets('$locale 4 stats', (tester) async {
      await pumpApp(tester, locale, const AppShell());
      await tester.tap(find.byIcon(Icons.bar_chart_outlined).first);
      await tester.pump(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 1));
      await save(tester, locale, 4);
      await finish(tester);
    });

    testWidgets('$locale 5 year heatmap', (tester) async {
      await pumpApp(tester, locale, const AppShell());
      await tester.tap(find.byIcon(Icons.bar_chart_outlined).first);
      await tester.pump(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 1));
      final title = find.text(
        lookupAppLocalizations(Locale(locale)).yearHeatmapTitle,
      );
      await tester.scrollUntilVisible(
        title,
        400,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(title);
      await tester.pump(const Duration(seconds: 1));
      await tester.drag(find.byType(Scrollable).first, const Offset(0, 90));
      await tester.pump(const Duration(seconds: 1));
      await save(tester, locale, 5);
      await finish(tester);
    });

    testWidgets('$locale 6 timers', (tester) async {
      await pumpApp(tester, locale, const AppShell());
      await tester.tap(find.byIcon(Icons.timer_outlined).first);
      await tester.pump(const Duration(seconds: 1));
      await save(tester, locale, 6);
      await finish(tester);
    });

    testWidgets('$locale 7 settings', (tester) async {
      AppPreferencesRepository.instance.flipModeEnabled = true;
      AppPreferencesRepository.instance.strictModeEnabled = true;
      await AppPreferencesRepository.instance.setAmbientSound(
        AmbientSound.rain,
      );
      await pumpApp(tester, locale, const SettingsScreen());
      await save(tester, locale, 7);
      AppPreferencesRepository.instance.strictModeEnabled = false;
      await finish(tester);
    });
  }
}

/// About three months of plausible history ending today, with a long streak
/// and one bridged day, so stats and the heatmap look lived-in.
Future<void> _seedHistory() async {
  final repo = SessionRepository.instance;
  final now = DateTime.now();
  final tags = ['@study', '@work', '@reading'];
  for (var d = 0; d < 110; d++) {
    if (d == 9) continue; // bridged by streak freeze
    if (d > 24 && (d * 7) % 5 == 0) continue; // older gaps
    final sessions = 1 + (d * 13) % 3;
    for (var s = 0; s < sessions; s++) {
      final end = DateTime(now.year, now.month, now.day - d, 9 + s * 3, 30);
      if (end.isAfter(now)) continue;
      final focus = 25 * 60 * (1 + (d + s) % 3);
      await repo.saveFocusSession(
        FocusSession(
          id: 'f$d-$s',
          createdAt: end.subtract(Duration(seconds: focus + 600)),
          endedAt: end,
          focusSeconds: 1500,
          breakSeconds: 300,
          cyclesPlanned: focus ~/ 1500,
          cyclesCompleted: focus ~/ 1500,
          totalFocusCompletedSeconds: focus,
          isFinished: true,
          tag: tags[(d + s) % 3],
          interruptions: (d + s) % 4 == 0 ? 1 : 0,
        ),
        mirrorToServer: false,
      );
    }
  }
  final todayEnd = DateTime(now.year, now.month, now.day, 8, 50);
  await repo.saveTimerSession(
    TimerSession(
      id: 't-today',
      createdAt: todayEnd.subtract(const Duration(minutes: 50)),
      startedAt: todayEnd.subtract(const Duration(minutes: 50)),
      endedAt: todayEnd,
      plannedSeconds: 3000,
      completedSeconds: 3000,
      isFinished: true,
      sessionType: SessionType.timer,
      tag: '@work',
    ),
    mirrorToServer: false,
  );
}
