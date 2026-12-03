import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/tokens.dart';

/// Upper bound for a single countdown or stage typed by hand.
const maxPickerSeconds = 23 * 3600 + 59 * 60 + 59;

/// Hours / minutes / seconds, each with its own -/+ stepper; tapping the
/// digits opens a keypad. Never produces a value outside 0..[max].
class DurationPicker extends StatelessWidget {
  const DurationPicker({
    super.key,
    required this.seconds,
    required this.onChanged,
    this.max = maxPickerSeconds,
    this.showHours = true,
  });

  final int seconds;
  final ValueChanged<int> onChanged;
  final int max;
  final bool showHours;

  void _set(int value) => onChanged(value.clamp(0, max));

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final h = seconds ~/ 3600;
    final m = (seconds % 3600) ~/ 60;
    final s = seconds % 60;
    Widget unit(String label, int value, int step, int part) => _Unit(
      label: label,
      value: value,
      onMinus: () => _set(seconds - step),
      onPlus: () => _set(seconds + step),
      onTap: () async {
        final typed = await showDurationKeypad(context, initial: seconds);
        if (typed != null) _set(typed);
      },
      semanticsLabel: '$label $value',
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (showHours) ...[
          Expanded(child: unit(l10n.unitHours, h, 3600, 0)),
          const _Colon(),
        ],
        Expanded(child: unit(l10n.unitMinutes, m, 60, 1)),
        const _Colon(),
        Expanded(child: unit(l10n.unitSeconds, s, 1, 2)),
      ],
    );
  }
}

class _Colon extends StatelessWidget {
  const _Colon();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: Space.xs),
    child: Text(':', style: Theme.of(context).textTheme.headlineLarge),
  );
}

class _Unit extends StatelessWidget {
  const _Unit({
    required this.label,
    required this.value,
    required this.onMinus,
    required this.onPlus,
    required this.onTap,
    required this.semanticsLabel,
  });

  final String label;
  final int value;
  final VoidCallback onMinus;
  final VoidCallback onPlus;
  final VoidCallback onTap;
  final String semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: onPlus,
          icon: const Icon(Icons.keyboard_arrow_up_rounded),
          tooltip: '${l10n.increase} $label',
        ),
        Semantics(
          button: true,
          label: semanticsLabel,
          hint: l10n.tapToType,
          excludeSemantics: true,
          child: InkWell(
            borderRadius: BorderRadius.circular(Radii.md),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: Space.sm,
                vertical: Space.xs / 2,
              ),
              child: Text(
                value.toString().padLeft(2, '0'),
                style: theme.textTheme.headlineLarge?.copyWith(
                  fontSize: 44,
                  fontWeight: FontWeight.w300,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
          ),
        ),
        Text(label, style: theme.textTheme.bodySmall),
        IconButton(
          onPressed: onMinus,
          icon: const Icon(Icons.keyboard_arrow_down_rounded),
          tooltip: '${l10n.decrease} $label',
        ),
      ],
    );
  }
}

/// Phone-style keypad: digits shift in from the right (1-5-3-0 = 15:30).
/// Returns null when cancelled; minutes/seconds over 59 are carried over.
Future<int?> showDurationKeypad(BuildContext context, {int initial = 0}) =>
    showDialog<int>(
      context: context,
      builder: (_) => _KeypadDialog(initial: initial),
    );

class _KeypadDialog extends StatefulWidget {
  const _KeypadDialog({required this.initial});

  final int initial;

  @override
  State<_KeypadDialog> createState() => _KeypadDialogState();
}

class _KeypadDialogState extends State<_KeypadDialog> {
  String _digits = '';

  int get _value {
    final padded = _digits.padLeft(6, '0');
    final h = int.parse(padded.substring(0, 2));
    final m = int.parse(padded.substring(2, 4));
    final s = int.parse(padded.substring(4, 6));
    return (h * 3600 + m * 60 + s).clamp(0, maxPickerSeconds);
  }

  void _type(String d) {
    if (_digits.length >= 6) return;
    if (_digits.isEmpty && d == '0') return;
    setState(() => _digits += d);
    HapticFeedback.selectionClick();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final padded = _digits.padLeft(6, '0');
    final display =
        '${padded.substring(0, 2)}:${padded.substring(2, 4)}:${padded.substring(4, 6)}';
    Widget key(String label, {VoidCallback? onTap, Widget? child}) => Padding(
      padding: const EdgeInsets.all(Space.xs),
      child: SizedBox(
        height: 52,
        child: FilledButton.tonal(
          onPressed: onTap ?? () => _type(label),
          child:
              child ??
              Text(label, style: Theme.of(context).textTheme.titleLarge),
        ),
      ),
    );
    return AlertDialog(
      title: Text(l10n.enterDuration),
      content: SizedBox(
        width: 300,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _digits.isEmpty && widget.initial > 0 ? l10n.typeDigits : display,
              style: theme.textTheme.headlineLarge?.copyWith(
                fontFeatures: const [FontFeature.tabularFigures()],
                color: _digits.isEmpty
                    ? theme.colorScheme.onSurfaceVariant
                    : null,
              ),
            ),
            const SizedBox(height: Space.xs),
            Text(l10n.keypadHint, style: theme.textTheme.bodySmall),
            const SizedBox(height: Space.md),
            for (final row in const [
              ['1', '2', '3'],
              ['4', '5', '6'],
              ['7', '8', '9'],
            ])
              Row(children: [for (final d in row) Expanded(child: key(d))]),
            Row(
              children: [
                Expanded(
                  child: key(
                    'C',
                    onTap: () => setState(() => _digits = ''),
                    child: Text(l10n.clearAction),
                  ),
                ),
                Expanded(child: key('0')),
                Expanded(
                  child: key(
                    '<',
                    onTap: _digits.isEmpty
                        ? null
                        : () => setState(
                            () => _digits = _digits.substring(
                              0,
                              _digits.length - 1,
                            ),
                          ),
                    child: Icon(
                      Icons.backspace_outlined,
                      semanticLabel: l10n.deleteDigit,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _digits.isEmpty || _value == 0
              ? null
              : () => Navigator.pop(context, _value),
          child: Text(l10n.ok),
        ),
      ],
    );
  }
}
