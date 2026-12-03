import 'package:flip_focus/core/theme/app_theme.dart';
import 'package:flip_focus/core/theme/tokens.dart';
import 'package:flip_focus/core/widgets/flip_clock.dart';
import 'package:flip_focus/core/time/clock.dart';
import 'package:flip_focus/core/time/runs.dart';
import 'package:flip_focus/core/time/timer_hub.dart';
import 'package:flip_focus/data/repositories/app_preferences_repository.dart';
import 'package:flip_focus/data/repositories/toolkit_settings_repository.dart';
import 'package:flip_focus/features/session/session_launcher.dart';
import 'package:flip_focus/features/timers/screens/run_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flip_focus/l10n/generated/app_localizations.dart';
import 'package:flip_focus/core/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

double _contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final hi = la > lb ? la : lb;
  final lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

final _themes = <String, ThemeData>{
  'signalLight': AppTheme.signalLight,
  'signalDark': AppTheme.signalDark,
  'dark': AppTheme.dark,
  'softLight': AppTheme.softLight,
  'cleanGrey': AppTheme.cleanGrey,
  'midnight': AppTheme.midnight,
  'amoled': AppTheme.amoled,
  'violet': AppTheme.violet,
  'mint': AppTheme.mint,
  'mono': AppTheme.mono,
  'amberGold': AppTheme.amberGold,
  'forestNight': AppTheme.forestNight,
  'oceanDeep': AppTheme.oceanDeep,
};

Widget _host(Widget child, {ThemeData? theme, MediaQueryData? media}) =>
    MaterialApp(
      theme: theme ?? AppTheme.signalDark,
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) => MediaQuery(
          data: media ?? MediaQuery.of(context),
          child: Scaffold(body: child),
        ),
      ),
    );

void main() {
  group('formatFixedClock', () {
    test('keeps two minute digits so the width never jumps', () {
      expect(formatFixedClock(600), '10:00');
      expect(formatFixedClock(599), '09:59');
      expect(formatFixedClock(5), '00:05');
      expect(formatFixedClock(-3), '00:00');
    });

    test('shows hours for the whole session when asked', () {
      expect(formatFixedClock(3599, showHours: true), '0:59:59');
      expect(formatFixedClock(3600), '1:00:00');
    });
  });

  group('themes', () {
    test('every theme carries the design tokens', () {
      for (final entry in _themes.entries) {
        expect(
          entry.value.extension<AppTokens>(),
          isNotNull,
          reason: entry.key,
        );
      }
    });

    test('text and flip digits meet WCAG AA contrast in every theme', () {
      for (final MapEntry(key: name, value: theme) in _themes.entries) {
        final s = theme.colorScheme;
        final t = theme.extension<AppTokens>()!;
        final bg = theme.scaffoldBackgroundColor;
        expect(_contrast(s.onSurface, bg), greaterThan(4.5), reason: name);
        expect(
          _contrast(s.onSurface, s.surface),
          greaterThan(4.5),
          reason: name,
        );
        expect(
          _contrast(s.onSurfaceVariant, s.surface),
          greaterThan(4.5),
          reason: '$name secondary text',
        );
        expect(
          _contrast(s.onPrimary, s.primary),
          greaterThan(4.5),
          reason: '$name button label',
        );
        // Big digits: AA large-text threshold.
        expect(
          _contrast(t.onFlipCard, t.flipCard),
          greaterThan(3),
          reason: '$name flip digits',
        );
      }
    });

    test('the brand theme has a light and a dark variant', () {
      expect(AppTheme.signalLight.brightness, Brightness.light);
      expect(AppTheme.signalDark.brightness, Brightness.dark);
      expect(AppTheme.signalDark.colorScheme.primary, AppTheme.brandLime);
    });
  });

  group('FlipDigit', () {
    testWidgets('flips through a 3D transform and settles on the new digit', (
      tester,
    ) async {
      Widget digit(String v) =>
          _host(Center(child: FlipDigit(value: v, height: 100)));
      await tester.pumpWidget(digit('5'));
      expect(find.text('5'), findsOneWidget);

      await tester.pumpWidget(digit('4'));
      await tester.pump(const Duration(milliseconds: 60));
      // Mid-flip: old and new digit are both on screen, one half rotating.
      expect(find.text('5'), findsWidgets);
      expect(find.text('4'), findsWidgets);
      expect(find.byType(Transform), findsWidgets);

      await tester.pumpAndSettle();
      expect(find.text('5'), findsNothing);
      expect(find.text('4'), findsOneWidget);
    });

    testWidgets('without animations it cross-fades, never rotates', (
      tester,
    ) async {
      Widget digit(String v) => _host(
        Center(child: FlipDigit(value: v, height: 100, animate: false)),
      );
      await tester.pumpWidget(digit('5'));
      await tester.pumpWidget(digit('4'));
      await tester.pump(const Duration(milliseconds: 60));
      expect(
        find.descendant(
          of: find.byType(FlipDigit),
          matching: find.byType(Transform),
        ),
        findsNothing,
      );
      await tester.pumpAndSettle();
      expect(find.text('4'), findsOneWidget);
    });

    testWidgets('TimerDisplay honors the system "remove animations" flag', (
      tester,
    ) async {
      await tester.pumpWidget(
        _host(
          const TimerDisplay(text: '10:00'),
          media: const MediaQueryData(disableAnimations: true),
        ),
      );
      final digits = tester.widgetList<FlipDigit>(find.byType(FlipDigit));
      expect(digits, hasLength(4));
      expect(digits.every((d) => !d.animate), isTrue);
    });

    testWidgets('TimerDisplay exposes one label, not the separate digits', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        _host(const TimerDisplay(text: '25:00', semanticsLabel: '25:00 left')),
      );
      expect(find.bySemanticsLabel('25:00 left'), findsOneWidget);
      expect(find.bySemanticsLabel('2'), findsNothing);
      handle.dispose();
    });
  });

  group('RunScreen layout', () {
    late FakeTimeSource time;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await AppPreferencesRepository.instance.initialize();
      AppPreferencesRepository.instance.flipModeEnabled = false;
      ToolkitSettingsRepository.instance.settings = ToolkitSettings();
      time = FakeTimeSource(DateTime(2026, 10, 31, 9));
      TimerHub.instance = TimerHub(time: time);
    });

    for (final (name, size) in [
      ('small phone', const Size(320, 568)),
      ('phone landscape', const Size(800, 360)),
      ('tablet', const Size(1024, 768)),
    ]) {
      testWidgets('no overflow on a $name at 200% text', (tester) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        final run = TimerHub.instance.startProgram(
          SessionLauncher.focusProgram(
            name: 'Focus',
            focusMinutes: 25,
            breakMinutes: 5,
            cycles: 4,
          ),
          source: RunSource.focus,
        );
        TimerHub.instance.pause(run.id);
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.signalDark,
            locale: const Locale('en'),
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: const TextScaler.linear(2)),
              child: child!,
            ),
            home: RunScreen(runId: run.id),
          ),
        );
        await tester.pump();
        expect(tester.takeException(), isNull);
        expect(find.text('Resume'), findsOneWidget);
        TimerHub.instance.stopTicker();
      });
    }
  });
}
