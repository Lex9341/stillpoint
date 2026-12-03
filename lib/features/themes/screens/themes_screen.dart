import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../data/repositories/app_preferences_repository.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/billing_repository.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../controllers/theme_controller.dart';

class ThemesScreen extends StatelessWidget {
  const ThemesScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.themes)),
    body: ResponsiveScaffold(
      child: ListenableBuilder(
        listenable: Listenable.merge([
          AppPreferencesRepository.instance,
          BillingRepository.instance,
          AuthRepository.instance,
        ]),
        builder: (context, _) {
          final hasVip = BillingRepository.instance.hasVip;
          return ListView(
            children: [
              AppCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    // Free themes first, VIP ones at the end.
                    for (final choice in [
                      ...AppThemeChoice.values.where((c) => !c.isVip),
                      ...AppThemeChoice.values.where((c) => c.isVip),
                    ]) ...[
                      if (choice != AppThemeChoice.values.first)
                        const Divider(height: 1),
                      _ThemeTile(
                        label: themeChoiceLabel(choice, context.l10n),
                        subtitle: choice == AppThemeChoice.system
                            ? context.l10n.themeSystemHint
                            : null,
                        choice: choice,
                        colors: themePreview(choice),
                        // VIP themes are always listed (locked without VIP)
                        // so users can see what the purchase unlocks.
                        locked: choice.isVip && !hasVip,
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: Space.lg),
              if (hasVip)
                AppCard(
                  child: Row(
                    children: [
                      const Icon(Icons.auto_awesome_outlined),
                      const SizedBox(width: Space.md),
                      Expanded(child: Text(context.l10n.vipUnlocked)),
                    ],
                  ),
                )
              else
                const _VipUpgradeCard(),
            ],
          );
        },
      ),
    ),
  );
}

class _VipUpgradeCard extends StatelessWidget {
  const _VipUpgradeCard();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final billing = BillingRepository.instance;
    final error = switch (billing.lastError) {
      null => null,
      BillingError.storeUnavailable => l10n.storeUnavailable,
      BillingError.vipUnavailable => l10n.vipUnavailable,
      BillingError.vipNotFound => l10n.vipNotFound,
      BillingError.failed => l10n.purchaseFailed,
      final other => other,
    };
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.lock_outline),
              const SizedBox(width: Space.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.vipThemeCollection,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: Space.xs),
                    Text(l10n.vipDescriptionReal),
                    const SizedBox(height: Space.md),
                    for (final benefit in [
                      l10n.vipBenefitStats,
                      l10n.vipBenefitAmbient,
                      l10n.vipBenefitFreeze,
                      l10n.vipBenefitThemes,
                      l10n.vipBenefitSounds,
                      l10n.vipBenefitTags,
                    ])
                      Padding(
                        padding: const EdgeInsets.only(top: Space.xs),
                        child: Row(
                          children: [
                            Icon(
                              Icons.check_circle_outline,
                              size: 18,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            const SizedBox(width: Space.sm),
                            Expanded(child: Text(benefit)),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          if (error != null) ...[
            const SizedBox(height: Space.md),
            Text(
              error,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: Theme.of(context).colorScheme.error),
            ),
          ],
          if (billing.isPending) ...[
            const SizedBox(height: Space.md),
            Text(l10n.vipPendingPayment),
          ],
          const SizedBox(height: Space.lg),
          // A Google Play purchase belongs to the Google account on the phone:
          // no Stillpoint sign-in is needed to buy or to keep it.
          PrimaryButton(
            label: billing.isPurchasing
                ? l10n.purchasePending
                : billing.price != null
                ? l10n.upgradeToVipPrice(billing.price!)
                : l10n.upgradeToVip,
            onPressed: billing.isPurchasing || billing.isPending
                ? null
                : billing.purchaseVip,
          ),
          const SizedBox(height: Space.sm),
          Text(
            l10n.vipOneTime,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          TextButton(
            onPressed: billing.restorePurchases,
            child: Text(l10n.restorePurchases),
          ),
        ],
      ),
    );
  }
}

/// User-facing name of a theme.
String themeChoiceLabel(AppThemeChoice choice, AppLocalizations l10n) =>
    switch (choice) {
      AppThemeChoice.system => l10n.themeSystem,
      AppThemeChoice.darkGrey => l10n.darkGrey,
      AppThemeChoice.softLight => l10n.softLight,
      AppThemeChoice.cleanGrey => l10n.cleanGrey,
      AppThemeChoice.midnight => l10n.themeMidnight,
      AppThemeChoice.amoled => l10n.themeAmoled,
      AppThemeChoice.violet => l10n.themeViolet,
      AppThemeChoice.mint => l10n.themeMint,
      AppThemeChoice.mono => l10n.themeMono,
      AppThemeChoice.amberGold => l10n.amberGold,
      AppThemeChoice.forestNight => l10n.forestNight,
      AppThemeChoice.oceanDeep => l10n.oceanDeep,
    };

/// Swatches shown next to a theme name: the theme's own background and
/// accent, read from the theme itself so they can't drift apart.
List<Color> themePreview(AppThemeChoice choice) {
  ThemeData of(AppThemeChoice c) => switch (c) {
    AppThemeChoice.system => AppTheme.signalLight,
    AppThemeChoice.darkGrey => AppTheme.dark,
    AppThemeChoice.softLight => AppTheme.softLight,
    AppThemeChoice.cleanGrey => AppTheme.cleanGrey,
    AppThemeChoice.midnight => AppTheme.midnight,
    AppThemeChoice.amoled => AppTheme.amoled,
    AppThemeChoice.violet => AppTheme.violet,
    AppThemeChoice.mint => AppTheme.mint,
    AppThemeChoice.mono => AppTheme.mono,
    AppThemeChoice.amberGold => AppTheme.amberGold,
    AppThemeChoice.forestNight => AppTheme.forestNight,
    AppThemeChoice.oceanDeep => AppTheme.oceanDeep,
  };
  if (choice == AppThemeChoice.system) {
    return [
      AppTheme.signalLight.scaffoldBackgroundColor,
      AppTheme.brandLime,
      AppTheme.signalDark.scaffoldBackgroundColor,
    ];
  }
  final theme = of(choice);
  return [theme.scaffoldBackgroundColor, theme.colorScheme.primary];
}

class _ThemeTile extends StatelessWidget {
  const _ThemeTile({
    required this.label,
    this.subtitle,
    required this.choice,
    required this.colors,
    this.locked = false,
  });
  final String label;
  final String? subtitle;
  final AppThemeChoice choice;
  final List<Color> colors;
  final bool locked;

  @override
  Widget build(BuildContext context) => ListTile(
    onTap: locked
        ? () =>
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(context.l10n.vipOnly)))
        : () => ThemeController.instance.select(choice),
    title: Text(label),
    subtitle: locked
        ? Text(context.l10n.vipOnly)
        : subtitle == null
        ? null
        : Text(subtitle!),
    leading: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < colors.length; i++)
          Container(
            width: 16,
            height: 32,
            decoration: BoxDecoration(
              color: colors[i],
              borderRadius: BorderRadius.horizontal(
                left: Radius.circular(i == 0 ? Radii.sm : 0),
                right: Radius.circular(i == colors.length - 1 ? Radii.sm : 0),
              ),
            ),
          ),
      ],
    ),
    trailing: Icon(
      locked
          ? Icons.lock_outline
          : ThemeController.instance.effectiveChoice == choice
          ? Icons.check_circle
          : Icons.circle_outlined,
    ),
  );
}
