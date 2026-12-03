import '../../../core/theme/tokens.dart';
import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../core/widgets/section_title.dart';
import '../../../data/network/api_client.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/billing_repository.dart';
import '../../../data/repositories/sync_repository.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../settings/screens/settings_screen.dart';
import '../../themes/screens/themes_screen.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) => ResponsiveScaffold(
    child: ListView(
      children: [
        Text(
          context.l10n.account,
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        const SizedBox(height: Space.xl),
        ListenableBuilder(
          listenable: Listenable.merge([
            AuthRepository.instance,
            BillingRepository.instance,
          ]),
          builder: (context, _) {
            final auth = AuthRepository.instance;
            final billing = BillingRepository.instance;
            final isSignedIn = auth.isSignedIn;
            final hasVip = billing.hasVip;
            final title = isSignedIn
                ? (auth.currentEmail ?? context.l10n.flipFocusUser)
                : context.l10n.flipFocusUser;
            final subtitle = hasVip
                ? context.l10n.vipUnlocked
                : context.l10n.freePlan;
            return AppCard(
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Theme.of(
                      context,
                    ).colorScheme.primaryContainer,
                    child: const Icon(Icons.person_outline),
                  ),
                  const SizedBox(width: Space.lg),
                  // The plan used to sit in a trailing Chip, which squeezed
                  // the name to "Пользо…" on a 360 dp phone. A pill under
                  // the name says the same thing once and never wraps.
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: Space.sm),
                        _PlanPill(label: subtitle, vip: hasVip),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: Space.md),
        ListenableBuilder(
          listenable: BillingRepository.instance,
          builder: (context, _) {
            final hasVip = BillingRepository.instance.hasVip;
            return InkWell(
              borderRadius: BorderRadius.circular(Radii.lg),
              onTap: () => Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const ThemesScreen())),
              child: AppCard(
                child: Row(
                  children: [
                    Icon(hasVip ? Icons.auto_awesome : Icons.lock_outline),
                    const SizedBox(width: Space.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            hasVip
                                ? context.l10n.vipUnlocked
                                : context.l10n.vipThemeCollection,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: Space.xs),
                          Text(
                            hasVip
                                ? context.l10n.vipUnlockedDescription
                                : context.l10n.vipDescriptionReal,
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: Space.xxl),
        SectionTitle(context.l10n.personalize),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.palette_outlined),
                title: Text(context.l10n.themes),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => const ThemesScreen())),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.settings_outlined),
                title: Text(context.l10n.settings),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const SettingsScreen()),
                ),
              ),
            ],
          ),
        ),
        // Sign-in needs the backend; builds without one hide it entirely.
        if (ApiClient.instance.isConfigured) ...[
          const SizedBox(height: Space.xxl),
          SectionTitle(context.l10n.account),
          const _AccountAuthSection(),
        ],
      ],
    ),
  );
}

class _AccountAuthSection extends StatefulWidget {
  const _AccountAuthSection();

  @override
  State<_AccountAuthSection> createState() => _AccountAuthSectionState();
}

class _AccountAuthSectionState extends State<_AccountAuthSection> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isRegisterMode = false;
  bool _isSubmitting = false;
  String? _errorText;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _isSubmitting = true;
      _errorText = null;
    });
    final auth = AuthRepository.instance;
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final result = _isRegisterMode
        ? await auth.register(email, password)
        : await auth.login(email, password);
    if (!mounted) return;
    if (result.isSuccess) {
      unawaited(SyncRepository.instance.syncAfterSignIn());
    } else {
      setState(() => _errorText = result.errorMessage);
    }
    setState(() => _isSubmitting = false);
  }

  Future<void> _confirmDeleteAccount() async {
    final l10n = context.l10n;
    final deleted = await showDialog<bool>(
      context: context,
      builder: (context) => _DeleteAccountDialog(l10n: l10n),
    );
    if ((deleted ?? false) && mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.accountDeleted)));
    }
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: AuthRepository.instance,
    builder: (context, _) {
      final auth = AuthRepository.instance;
      final l10n = context.l10n;
      if (auth.isSignedIn) {
        return AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Icon(Icons.verified_user_outlined),
                  const SizedBox(width: Space.md),
                  Expanded(
                    child: Text(l10n.signedInAs(auth.currentEmail ?? '')),
                  ),
                ],
              ),
              const SizedBox(height: Space.sm),
              Text(
                l10n.accountSyncNote,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: Space.lg),
              SecondaryButton(
                label: l10n.signOut,
                onPressed: () => AuthRepository.instance.signOut(),
              ),
              const SizedBox(height: Space.sm),
              TextButton(
                onPressed: _confirmDeleteAccount,
                style: TextButton.styleFrom(
                  foregroundColor: Theme.of(context).colorScheme.error,
                ),
                child: Text(l10n.deleteAccount),
              ),
            ],
          ),
        );
      }

      return AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              _isRegisterMode ? l10n.createAccount : l10n.signIn,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: Space.md),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              autocorrect: false,
              decoration: InputDecoration(labelText: l10n.email),
            ),
            const SizedBox(height: Space.md),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: InputDecoration(labelText: l10n.password),
            ),
            if (_errorText != null) ...[
              const SizedBox(height: Space.sm),
              Text(
                _errorText!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.error,
                ),
              ),
            ],
            const SizedBox(height: Space.lg),
            PrimaryButton(
              label: _isRegisterMode ? l10n.createAccount : l10n.signIn,
              onPressed: _isSubmitting ? null : _submit,
            ),
            const SizedBox(height: Space.sm),
            TextButton(
              onPressed: _isSubmitting
                  ? null
                  : () => setState(() {
                      _isRegisterMode = !_isRegisterMode;
                      _errorText = null;
                    }),
              child: Text(
                _isRegisterMode ? l10n.alreadyHaveAccount : l10n.needAccount,
              ),
            ),
          ],
        ),
      );
    },
  );
}

class _DeleteAccountDialog extends StatefulWidget {
  const _DeleteAccountDialog({required this.l10n});
  final AppLocalizations l10n;

  @override
  State<_DeleteAccountDialog> createState() => _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends State<_DeleteAccountDialog> {
  final _passwordController = TextEditingController();
  bool _isSubmitting = false;
  String? _errorText;

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _confirm() async {
    setState(() {
      _isSubmitting = true;
      _errorText = null;
    });
    final result = await AuthRepository.instance.deleteAccount(
      _passwordController.text,
    );
    if (!mounted) return;
    if (result.isSuccess) {
      Navigator.of(context).pop(true);
      return;
    }
    setState(() {
      _isSubmitting = false;
      _errorText = result.errorMessage;
    });
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.l10n.deleteAccountConfirmTitle),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(widget.l10n.deleteAccountConfirmMessage),
        const SizedBox(height: Space.md),
        TextField(
          controller: _passwordController,
          obscureText: true,
          autofocus: true,
          decoration: InputDecoration(labelText: widget.l10n.password),
        ),
        if (_errorText != null) ...[
          const SizedBox(height: Space.sm),
          Text(
            _errorText!,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.error,
            ),
          ),
        ],
      ],
    ),
    actions: [
      TextButton(
        onPressed: _isSubmitting ? null : () => Navigator.of(context).pop(),
        child: Text(widget.l10n.cancel),
      ),
      FilledButton(
        onPressed: _isSubmitting ? null : _confirm,
        style: FilledButton.styleFrom(
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
        child: Text(widget.l10n.deleteAccount),
      ),
    ],
  );
}

class _PlanPill extends StatelessWidget {
  const _PlanPill({required this.label, required this.vip});

  final String label;
  final bool vip;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final background = vip ? scheme.primary : scheme.surfaceContainerHighest;
    final foreground = vip ? scheme.onPrimary : scheme.onSurfaceVariant;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: Space.md,
          vertical: Space.xs,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              vip ? Icons.auto_awesome : Icons.person_outline,
              size: 14,
              color: foreground,
            ),
            const SizedBox(width: Space.xs),
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(
                  context,
                ).textTheme.labelMedium?.copyWith(color: foreground),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
