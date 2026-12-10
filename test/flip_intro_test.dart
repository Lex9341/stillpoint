import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stillpoint/core/l10n/l10n.dart';
import 'package:stillpoint/core/theme/app_theme.dart';
import 'package:stillpoint/data/repositories/app_preferences_repository.dart';
import 'package:stillpoint/data/services/flip_detector.dart';
import 'package:stillpoint/features/session/flip_intro_screen.dart';
import 'package:stillpoint/l10n/generated/app_localizations.dart';

import 'support/ui.dart';

/// The three-step flip tour with its live sensor test.
void main() {
  late StreamController<bool> flips;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppPreferencesRepository.instance.initialize();
    AppPreferencesRepository.instance.flipIntroSeen = false;
    flips = StreamController<bool>.broadcast();
    FlipDetector.instance.debugStream = flips.stream;
  });

  tearDown(() async {
    FlipDetector.instance.debugStream = null;
    FlipDetector.instance.debugSensorAnswers = null;
    await flips.close();
  });

  Future<void> open(WidgetTester tester) async {
    usePhoneSurface(tester);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.signalDark,
        locale: const Locale('en'),
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => FlipIntroScreen.maybeShow(context),
              child: const Text('go'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();
  }

  testWidgets('sensor test, three steps, then never again', (tester) async {
    await open(tester);
    expect(find.text('Put the phone face down'), findsOneWidget);
    expect(find.text('Waiting for the flip…'), findsOneWidget);

    flips.add(true);
    await tester.pumpAndSettle();
    expect(find.text('Sensor works — the phone is face down'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Pick it up — focus pauses'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('What counts'), findsOneWidget);
    expect(find.text('Skip'), findsNothing);
    await tester.tap(find.text('Got it'));
    await tester.pumpAndSettle();

    expect(find.text('go'), findsOneWidget);
    expect(AppPreferencesRepository.instance.flipIntroSeen, isTrue);

    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();
    expect(find.text('Put the phone face down'), findsNothing);
  });

  testWidgets('no sensor: an honest message', (tester) async {
    FlipDetector.instance.debugSensorAnswers = false;
    await open(tester);
    expect(find.textContaining("The sensor isn't answering"), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(AppPreferencesRepository.instance.flipIntroSeen, isTrue);
  });
}
