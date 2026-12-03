import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';

/// Shows a dialog asking for a whole number of minutes (1-1440), with the
/// same inline validation `HomeScreen`'s custom-timer flow has always used.
/// Shared so the custom-time picker and the "add preset" flow don't each
/// hand-roll their own copy of this validation.
Future<int?> promptForMinutes(
  BuildContext context, {
  required String title,
  int initial = 25,
}) async {
  final l10n = context.l10n;
  final controller = TextEditingController(text: initial.toString());
  final value = await showDialog<int>(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setDialogState) {
        String? errorText;
        final parsed = int.tryParse(controller.text);
        if (controller.text.isNotEmpty &&
            (parsed == null || parsed <= 0 || parsed > 1440)) {
          errorText = l10n.customTimeInvalid;
        }
        return AlertDialog(
          title: Text(title),
          content: TextField(
            controller: controller,
            autofocus: true,
            keyboardType: TextInputType.number,
            onChanged: (_) => setDialogState(() {}),
            decoration: InputDecoration(
              labelText: l10n.minutesInput,
              errorText: errorText,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: errorText != null || parsed == null
                  ? null
                  : () => Navigator.pop(context, parsed),
              child: Text(l10n.set),
            ),
          ],
        );
      },
    ),
  );
  controller.dispose();
  return value;
}
