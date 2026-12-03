import 'package:material_ui/material_ui.dart';

import '../theme/tokens.dart';

/// The one main action of a screen (start / pause). Full width up to a
/// comfortable maximum; [large] is the thumb-sized variant used on the
/// timer screens.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.large = false,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool large;

  static const _maxWidth = 420.0;

  @override
  Widget build(BuildContext context) {
    final style = FilledButton.styleFrom(
      minimumSize: Size.fromHeight(large ? 64 : 52),
      textStyle: large
          ? Theme.of(context).textTheme.titleLarge
          : Theme.of(context).textTheme.titleMedium,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(large ? Radii.lg : Radii.md),
      ),
    );
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: _maxWidth),
      child: SizedBox(
        width: double.infinity,
        child: icon == null
            ? FilledButton(
                style: style,
                onPressed: onPressed,
                child: Text(label),
              )
            : FilledButton.icon(
                style: style,
                onPressed: onPressed,
                icon: Icon(icon, size: large ? 28 : 22),
                label: Text(label),
              ),
      ),
    );
  }
}

/// A supporting action next to a [PrimaryButton]. [tonal] fills it with a
/// soft color for the most likely second action (e.g. "+1 min").
class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.tonal = false,
    this.onLongPress,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
  final IconData? icon;
  final bool tonal;

  @override
  Widget build(BuildContext context) {
    final child = Text(label, overflow: TextOverflow.ellipsis);
    final iconWidget = icon == null ? null : Icon(icon);
    if (tonal) {
      return FilledButton.tonalIcon(
        onPressed: onPressed,
        onLongPress: onLongPress,
        icon: iconWidget,
        label: child,
      );
    }
    return OutlinedButton.icon(
      onPressed: onPressed,
      onLongPress: onLongPress,
      icon: iconWidget,
      label: child,
    );
  }
}
