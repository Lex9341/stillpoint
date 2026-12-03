import 'package:material_ui/material_ui.dart';

import '../theme/tokens.dart';

/// A titled group of [SettingsTile]s on one card, separated by hairlines.
class SettingsSection extends StatelessWidget {
  const SettingsSection({
    required this.title,
    required this.children,
    super.key,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(Space.xs, 0, Space.xs, Space.sm),
            child: Semantics(
              header: true,
              child: Text(
                title,
                style: theme.textTheme.labelSmall?.copyWith(letterSpacing: 0.4),
              ),
            ),
          ),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                for (var i = 0; i < children.length; i++) ...[
                  if (i > 0) const Divider(height: 1, indent: 64),
                  children[i],
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// One settings row: icon badge, title, optional subtitle and either a
/// chevron (navigates), a switch ([value] + [onChanged]) or [trailing].
class SettingsTile extends StatelessWidget {
  const SettingsTile({
    required this.icon,
    required this.title,
    this.subtitle,
    this.onTap,
    this.value,
    this.onChanged,
    this.trailing,
    super.key,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  final bool? value;
  final ValueChanged<bool>? onChanged;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final leading = Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: scheme.primary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(Radii.md),
      ),
      child: Icon(icon, size: 20, color: scheme.primary),
    );
    final subtitleWidget = subtitle == null ? null : Text(subtitle!);
    if (value != null) {
      return SwitchListTile(
        secondary: leading,
        title: Text(title),
        subtitle: subtitleWidget,
        value: value!,
        onChanged: onChanged,
      );
    }
    return ListTile(
      leading: leading,
      title: Text(title),
      subtitle: subtitleWidget,
      trailing:
          trailing ??
          (onTap == null ? null : const Icon(Icons.chevron_right_rounded)),
      onTap: onTap,
    );
  }
}
