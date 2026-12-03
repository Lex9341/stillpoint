import 'package:stillpoint/core/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

import 'core/routing/app_shell.dart';
import 'data/repositories/app_preferences_repository.dart';
import 'data/repositories/billing_repository.dart';
import 'features/themes/controllers/theme_controller.dart';
import 'l10n/generated/app_localizations.dart';

class StillpointApp extends StatelessWidget {
  const StillpointApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      // Billing is included so a revoked VIP entitlement (see
      // ThemeController._effectiveChoice) falls back to a free theme
      // immediately, not just on the next app launch.
      listenable: Listenable.merge([
        AppPreferencesRepository.instance,
        BillingRepository.instance,
      ]),
      builder: (context, _) {
        final language = AppPreferencesRepository.instance.language;
        return MaterialApp(
          onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
          debugShowCheckedModeBanner: false,
          theme: ThemeController.instance.theme,
          darkTheme: ThemeController.instance.darkTheme,
          themeMode: ThemeController.instance.themeMode,
          locale: language == 'system' ? null : Locale(language),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: appLocalizationsDelegates,
          home: const AppShell(),
        );
      },
    );
  }
}
