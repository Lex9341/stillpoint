import 'package:material_ui/material_ui.dart';

/// A quick duration choice. Long press is the optional secondary action
/// (remove / edit), so it is announced to screen readers as well.
class PresetChip extends StatelessWidget {
  const PresetChip({
    required this.label,
    required this.selected,
    required this.onSelected,
    this.onLongPress,
    this.longPressHint,
    this.icon,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;
  final VoidCallback? onLongPress;
  final String? longPressHint;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => Semantics(
    onLongPressHint: onLongPress == null ? null : longPressHint,
    onLongPress: onLongPress,
    child: GestureDetector(
      onLongPress: onLongPress,
      child: ChoiceChip(
        avatar: icon == null ? null : Icon(icon, size: 18),
        label: Text(label),
        selected: selected,
        showCheckmark: false,
        onSelected: (_) => onSelected(),
      ),
    ),
  );
}
