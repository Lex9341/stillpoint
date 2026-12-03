import 'package:stillpoint/core/theme/app_theme.dart';
import 'package:stillpoint/data/repositories/app_preferences_repository.dart';
import 'package:stillpoint/data/repositories/billing_repository.dart';
import 'package:stillpoint/features/themes/controllers/theme_controller.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppPreferencesRepository.instance.initialize();
    BillingRepository.instance.hasVip = false;
  });

  tearDown(() async {
    await AppPreferencesRepository.instance.setTheme('system');
    BillingRepository.instance.hasVip = false;
  });

  test('amber gold applies while VIP is active', () async {
    BillingRepository.instance.hasVip = true;
    await AppPreferencesRepository.instance.setTheme('amberGold');

    expect(ThemeController.instance.choice, AppThemeChoice.amberGold);
    expect(
      ThemeController.instance.theme.scaffoldBackgroundColor,
      AppTheme.amberGold.scaffoldBackgroundColor,
    );
  });

  test('a revoked VIP entitlement falls back to a free theme even though the '
      'stored preference is still amberGold', () async {
    BillingRepository.instance.hasVip = true;
    await AppPreferencesRepository.instance.setTheme('amberGold');
    expect(ThemeController.instance.choice, AppThemeChoice.amberGold);

    // e.g. a refund or a failed re-verification revokes entitlement.
    BillingRepository.instance.hasVip = false;

    // The stored preference is untouched (so VIP coming back re-applies
    // it with no extra action from the user)...
    expect(ThemeController.instance.choice, AppThemeChoice.amberGold);
    // ...but it must not actually render while unentitled.
    expect(
      ThemeController.instance.theme.scaffoldBackgroundColor,
      isNot(AppTheme.amberGold.scaffoldBackgroundColor),
    );
    expect(
      ThemeController.instance.theme.scaffoldBackgroundColor,
      AppTheme.signalLight.scaffoldBackgroundColor,
    );
  });

  test('"As in system" is the default and follows the device brightness', () {
    expect(ThemeController.instance.choice, AppThemeChoice.system);
    expect(ThemeController.instance.themeMode, ThemeMode.system);
    expect(ThemeController.instance.theme.brightness, Brightness.light);
    expect(ThemeController.instance.darkTheme.brightness, Brightness.dark);
  });

  test('a fixed theme ignores the device brightness', () async {
    await AppPreferencesRepository.instance.setTheme('midnight');
    expect(ThemeController.instance.themeMode, ThemeMode.light);
    expect(
      ThemeController.instance.darkTheme.scaffoldBackgroundColor,
      AppTheme.midnight.scaffoldBackgroundColor,
    );
  });

  test(
    're-granting VIP re-applies the stored amber gold choice automatically',
    () async {
      BillingRepository.instance.hasVip = true;
      await AppPreferencesRepository.instance.setTheme('amberGold');
      BillingRepository.instance.hasVip = false;
      expect(
        ThemeController.instance.theme.scaffoldBackgroundColor,
        AppTheme.signalLight.scaffoldBackgroundColor,
      );

      BillingRepository.instance.hasVip = true;

      expect(
        ThemeController.instance.theme.scaffoldBackgroundColor,
        AppTheme.amberGold.scaffoldBackgroundColor,
      );
    },
  );
}
