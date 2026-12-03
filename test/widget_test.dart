import 'package:stillpoint/app.dart';
import 'package:stillpoint/data/repositories/app_preferences_repository.dart';
import 'package:stillpoint/l10n/generated/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await AppPreferencesRepository.instance.initialize();
  });

  testWidgets('app launches with four English destinations', (tester) async {
    usePhoneSurface(tester);
    await AppPreferencesRepository.instance.setLanguage('en');
    await tester.pumpWidget(const StillpointApp());
    await tester.pumpAndSettle();

    expect(find.text('Stillpoint'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Timers'), findsWidgets);
    expect(find.text('Stats'), findsOneWidget);
    expect(find.text('Account'), findsOneWidget);
    expect(
      AppLocalizations.of(tester.element(find.text('Stillpoint'))).clear,
      'Stop and save',
    );

    await _tapDestination(tester, 2);
    await tester.pumpAndSettle();
    // No sessions yet: the stats tab shows its empty state, not rows of 0.
    expect(find.text('No sessions yet.'), findsOneWidget);

    await _tapDestination(tester, 3);
    await tester.pumpAndSettle();
    // Tests run without --dart-define=API_BASE_URL, like a release built
    // without a backend: sign-in is hidden, VIP and themes stay.
    await tester.drag(find.byType(Scrollable).last, const Offset(0, -2000));
    await tester.pumpAndSettle();
    expect(find.text('Themes'), findsWidgets);
    expect(find.widgetWithText(TextField, 'Email'), findsNothing);
    expect(find.widgetWithText(TextField, 'Password'), findsNothing);
  });

  testWidgets('Russian locale translates navigation and privacy policy', (
    tester,
  ) async {
    usePhoneSurface(tester);
    await AppPreferencesRepository.instance.setLanguage('ru');
    await tester.pumpWidget(const StillpointApp());
    await tester.pumpAndSettle();

    expect(find.text('Главная'), findsOneWidget);
    expect(find.text('Таймеры'), findsWidgets);
    expect(find.text('Статистика'), findsOneWidget);
    expect(find.text('Аккаунт'), findsOneWidget);

    await _tapDestination(tester, 3);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Настройки'));
    await tester.pumpAndSettle();
    // Language lives in the "Appearance" section further down.
    await tester.scrollUntilVisible(
      find.text('Язык'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Язык'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Политика конфиденциальности'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Политика конфиденциальности'), findsOneWidget);

    // The settings list is taller than the test viewport since the focus
    // settings were added; bring the privacy entry into view first.
    await tester.ensureVisible(find.text('Политика конфиденциальности'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Политика конфиденциальности'));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'Создание аккаунта необязательно. Stillpoint полностью работает и без него, в офлайн-режиме.',
      ),
      findsOneWidget,
    );
    expect(
      find.text(
        'Stillpoint предлагает одну опциональную разовую покупку (пожизненный VIP) через Google Play. Google Play обрабатывает платёж напрямую — Stillpoint никогда не видит данные вашей карты. Покупка проверяется на серверах Google Play перед разблокировкой VIP. Подписок нет.',
      ),
      findsOneWidget,
    );
    expect(
      find.text('В приложении нет аналитики или отправки отчётов о сбоях.'),
      findsOneWidget,
    );
  });

  testWidgets('Settings language picker changes the app locale', (
    tester,
  ) async {
    usePhoneSurface(tester);
    await AppPreferencesRepository.instance.setLanguage('en');
    await tester.pumpWidget(const StillpointApp());
    await tester.pumpAndSettle();

    await _tapDestination(tester, 3);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Language'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.ensureVisible(find.text('Language'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Language'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Русский'));
    await tester.pumpAndSettle();

    expect(AppPreferencesRepository.instance.language, 'ru');
    expect(find.text('Настройки'), findsOneWidget);
    expect(find.text('Язык'), findsOneWidget);
  });
}

Future<void> _tapDestination(WidgetTester tester, int index) async {
  final navigationBar = find.byType(NavigationBar);
  final topLeft = tester.getTopLeft(navigationBar);
  final size = tester.getSize(navigationBar);
  await tester.tapAt(
    topLeft + Offset(size.width * ((index + 0.5) / 4), size.height / 2),
  );
}
