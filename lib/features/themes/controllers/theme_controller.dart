import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/repositories/app_preferences_repository.dart';
import '../../../data/repositories/billing_repository.dart';

enum AppThemeChoice {
  /// Brand "Signal" palette, light or dark following the device.
  system,
  darkGrey,
  softLight,
  cleanGrey,
  amberGold,
  forestNight,
  oceanDeep,
  midnight,
  amoled,
  violet,
  mint,
  mono;

  /// Themes unlocked by the VIP purchase.
  bool get isVip =>
      this == amberGold || this == forestNight || this == oceanDeep;
}

class ThemeController {
  ThemeController._();
  static final instance = ThemeController._();

  AppThemeChoice get choice => AppThemeChoice.values.firstWhere(
    (choice) => choice.name == AppPreferencesRepository.instance.themeName,
    orElse: () => AppThemeChoice.system,
  );

  /// The choice actually allowed to render right now. Selecting a VIP theme
  /// is already gated in the UI (see ThemesScreen), but the stored
  /// preference alone must not keep applying it forever if entitlement is
  /// later revoked (refund, failed re-verification, etc.) - so this is
  /// re-checked against live billing state on every read, not just once at
  /// selection time.
  AppThemeChoice get effectiveChoice {
    final selected = choice;
    if (selected.isVip && !BillingRepository.instance.hasVip) {
      return AppThemeChoice.system;
    }
    return selected;
  }

  /// Only "As in system" has a separate dark variant; every other theme is
  /// one fixed look.
  ThemeMode get themeMode => effectiveChoice == AppThemeChoice.system
      ? ThemeMode.system
      : ThemeMode.light;

  ThemeData get darkTheme =>
      effectiveChoice == AppThemeChoice.system ? AppTheme.signalDark : theme;

  ThemeData get theme => switch (effectiveChoice) {
    AppThemeChoice.system => AppTheme.signalLight,
    AppThemeChoice.darkGrey => AppTheme.dark,
    AppThemeChoice.softLight => AppTheme.softLight,
    AppThemeChoice.cleanGrey => AppTheme.cleanGrey,
    AppThemeChoice.amberGold => AppTheme.amberGold,
    AppThemeChoice.forestNight => AppTheme.forestNight,
    AppThemeChoice.oceanDeep => AppTheme.oceanDeep,
    AppThemeChoice.midnight => AppTheme.midnight,
    AppThemeChoice.amoled => AppTheme.amoled,
    AppThemeChoice.violet => AppTheme.violet,
    AppThemeChoice.mint => AppTheme.mint,
    AppThemeChoice.mono => AppTheme.mono,
  };

  Future<void> select(AppThemeChoice value) async {
    if (choice == value) return;
    await AppPreferencesRepository.instance.setTheme(value.name);
  }
}
