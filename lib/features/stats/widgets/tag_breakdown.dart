import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/utils/tag_labels.dart';
import '../../../core/utils/time_formatters.dart';
import '../../../core/widgets/app_card.dart';
import '../../../data/models/session_summary.dart';

/// Focused time per label, largest first. Untagged time is its own row.
class TagBreakdown extends StatelessWidget {
  const TagBreakdown({required this.sessions, super.key});

  final List<SessionSummary> sessions;

  static Map<String?, int> totals(List<SessionSummary> sessions) {
    final totals = <String?, int>{};
    for (final session in sessions) {
      totals.update(
        session.tag,
        (value) => value + session.completedSeconds,
        ifAbsent: () => session.completedSeconds,
      );
    }
    return totals;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final entries = totals(sessions).entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final max = entries.isEmpty ? 1 : entries.first.value.clamp(1, 1 << 62);
    return AppCard(
      child: Column(
        children: [
          for (final entry in entries)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: Space.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          entry.key == null
                              ? l10n.tagNone
                              : tagLabel(entry.key!, l10n),
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      Text(formatDuration(entry.value, l10n)),
                    ],
                  ),
                  const SizedBox(height: Space.sm),
                  LinearProgressIndicator(
                    value: entry.value / max,
                    minHeight: 6,
                    borderRadius: BorderRadius.circular(Radii.sm),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
