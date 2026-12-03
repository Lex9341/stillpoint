import 'dart:async';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/widgets/app_card.dart';
import '../../../data/models/session_summary.dart';
import '../../../data/repositories/billing_repository.dart';
import '../../../data/services/focus_report.dart';

/// VIP: the last 53 weeks as a grid of days shaded by focus minutes, plus
/// the month-by-month CSV report. Without VIP the grid is shown blurred
/// behind an unlock button, so people see what they'd get.
class YearHeatmap extends StatelessWidget {
  const YearHeatmap({
    required this.byDay,
    required this.sessions,
    this.protectedDays = const {},
    super.key,
  });

  final Map<DateTime, int> byDay;
  final List<SessionSummary> sessions;
  final Set<DateTime> protectedDays;

  static const weeks = 53;
  static const cell = 12.0;
  static const gap = 3.0;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: BillingRepository.instance,
    builder: (context, _) {
      final vip = BillingRepository.instance.hasVip;
      final grid = _Grid(byDay: byDay, protectedDays: protectedDays);
      return AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (vip)
              grid
            else
              Stack(
                alignment: Alignment.center,
                children: [
                  ImageFiltered(
                    imageFilter: ui.ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                    child: ExcludeSemantics(child: grid),
                  ),
                  FilledButton.icon(
                    onPressed: () =>
                        unawaited(BillingRepository.instance.purchaseVip()),
                    icon: const Icon(Icons.lock_open_rounded),
                    label: Text(context.l10n.upgradeToVip),
                  ),
                ],
              ),
            const SizedBox(height: Space.md),
            Text(
              vip
                  ? context.l10n.yearHeatmapHint
                  : context.l10n.yearHeatmapLocked,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            if (vip) ...[
              const SizedBox(height: Space.sm),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: OutlinedButton.icon(
                  onPressed: () async {
                    final ok = await FocusReport.share(sessions);
                    if (!ok && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(context.l10n.reportFailed)),
                      );
                    }
                  },
                  icon: const Icon(Icons.table_chart_outlined),
                  label: Text(context.l10n.exportReport),
                ),
              ),
            ],
          ],
        ),
      );
    },
  );
}

class _Grid extends StatelessWidget {
  const _Grid({required this.byDay, required this.protectedDays});

  final Map<DateTime, int> byDay;
  final Set<DateTime> protectedDays;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    // Columns are weeks, Monday on top; the last column holds today.
    final lastMonday = DateTime(
      today.year,
      today.month,
      today.day - (today.weekday - 1),
    );
    final firstMonday = DateTime(
      lastMonday.year,
      lastMonday.month,
      lastMonday.day - 7 * (YearHeatmap.weeks - 1),
    );
    final maxSeconds = byDay.values.fold<int>(0, (m, v) => v > m ? v : m);
    Color shade(DateTime day) {
      // Fixed purple in every theme, so the hint text can name the colour.
      if (protectedDays.contains(day)) return const Color(0xFF9D8CFF);
      final seconds = byDay[day] ?? 0;
      if (seconds <= 0 || maxSeconds <= 0) {
        return colors.surfaceContainerHighest;
      }
      final level = (seconds / maxSeconds).clamp(0.15, 1.0);
      return colors.primary.withValues(alpha: level);
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      reverse: true,
      child: Semantics(
        label: context.l10n.yearHeatmapTitle,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var w = 0; w < YearHeatmap.weeks; w++)
              Padding(
                padding: const EdgeInsets.only(right: YearHeatmap.gap),
                child: Column(
                  children: [
                    for (var d = 0; d < 7; d++)
                      Builder(
                        builder: (context) {
                          final day = DateTime(
                            firstMonday.year,
                            firstMonday.month,
                            firstMonday.day + w * 7 + d,
                          );
                          final future = day.isAfter(today);
                          return Container(
                            width: YearHeatmap.cell,
                            height: YearHeatmap.cell,
                            margin: const EdgeInsets.only(
                              bottom: YearHeatmap.gap,
                            ),
                            decoration: BoxDecoration(
                              color: future ? null : shade(day),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          );
                        },
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
