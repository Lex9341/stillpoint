import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/utils/time_formatters.dart';
import '../../../core/widgets/app_card.dart';

/// Bar chart of completed focus minutes for each of the last 7 calendar
/// days (including today). Zero-value days are generated explicitly rather
/// than derived from [byDay]'s keys, so a day with no focus time shows as a
/// real, visible gap instead of silently disappearing.
class WeeklyFocusChart extends StatelessWidget {
  const WeeklyFocusChart({required this.byDay, super.key});

  final Map<DateTime, int> byDay;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).toString();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final days = [
      for (var i = 6; i >= 0; i--) today.subtract(Duration(days: i)),
    ];
    final minutesByDay = [for (final day in days) (byDay[day] ?? 0) / 60];
    final maxMinutes = minutesByDay.fold<double>(
      0,
      (max, value) => value > max ? value : max,
    );

    return AppCard(
      child: SizedBox(
        height: 180,
        child: BarChart(
          BarChartData(
            maxY: maxMinutes <= 0 ? 10 : maxMinutes * 1.2,
            barTouchData: BarTouchData(
              touchTooltipData: BarTouchTooltipData(
                getTooltipColor: (_) => colors.inverseSurface,
                getTooltipItem: (group, groupIndex, rod, rodIndex) {
                  final minutes = minutesByDay[group.x].round();
                  return BarTooltipItem(
                    '${formatDate(days[group.x])}\n'
                    '${context.l10n.minutesValue(minutes)}',
                    Theme.of(context).textTheme.labelMedium!.copyWith(
                      color: colors.onInverseSurface,
                    ),
                  );
                },
              ),
            ),
            gridData: FlGridData(
              drawVerticalLine: false,
              horizontalInterval: maxMinutes <= 0
                  ? 5
                  : (maxMinutes * 1.2 / 4).clamp(1, double.infinity),
              getDrawingHorizontalLine: (_) =>
                  FlLine(color: colors.outlineVariant, strokeWidth: 0.5),
            ),
            borderData: FlBorderData(show: false),
            titlesData: FlTitlesData(
              topTitles: const AxisTitles(),
              rightTitles: const AxisTitles(),
              leftTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 24,
                  getTitlesWidget: (value, meta) {
                    final index = value.toInt();
                    if (index < 0 || index >= days.length) {
                      return const SizedBox.shrink();
                    }
                    return Padding(
                      padding: const EdgeInsets.only(top: Space.sm),
                      child: Text(
                        DateFormat.E(locale).format(days[index]),
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    );
                  },
                ),
              ),
            ),
            barGroups: [
              for (var i = 0; i < days.length; i++)
                BarChartGroupData(
                  x: i,
                  barRods: [
                    BarChartRodData(
                      toY: minutesByDay[i],
                      color: colors.primary,
                      width: 18,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(Radii.sm),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
