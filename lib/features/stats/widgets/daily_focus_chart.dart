import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/widgets/app_card.dart';

/// Line chart of completed focus minutes per day over the last
/// [lookbackDays] calendar days (including today). Long enough to show a
/// trend, short enough to stay legible without horizontal scrolling.
class DailyFocusChart extends StatelessWidget {
  const DailyFocusChart({
    required this.byDay,
    this.lookbackDays = 30,
    super.key,
  });

  final Map<DateTime, int> byDay;
  final int lookbackDays;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final days = [
      for (var i = lookbackDays - 1; i >= 0; i--)
        today.subtract(Duration(days: i)),
    ];
    final minutesByDay = [for (final day in days) (byDay[day] ?? 0) / 60];
    final maxMinutes = minutesByDay.fold<double>(
      0,
      (max, value) => value > max ? value : max,
    );
    final labelStep = (days.length / 6).ceil().clamp(1, days.length);

    return AppCard(
      child: SizedBox(
        height: 180,
        child: LineChart(
          LineChartData(
            minY: 0,
            maxY: maxMinutes <= 0 ? 10 : maxMinutes * 1.2,
            lineTouchData: LineTouchData(
              touchTooltipData: LineTouchTooltipData(
                getTooltipColor: (_) => colors.inverseSurface,
                getTooltipItems: (spots) => [
                  for (final spot in spots)
                    LineTooltipItem(
                      '${_formatShort(days[spot.x.toInt()])}\n'
                      '${context.l10n.minutesValue(minutesByDay[spot.x.toInt()].round())}',
                      Theme.of(context).textTheme.labelMedium!.copyWith(
                        color: colors.onInverseSurface,
                      ),
                    ),
                ],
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
                  interval: labelStep.toDouble(),
                  getTitlesWidget: (value, meta) {
                    final index = value.toInt();
                    if (index < 0 ||
                        index >= days.length ||
                        index % labelStep != 0) {
                      return const SizedBox.shrink();
                    }
                    return Padding(
                      padding: const EdgeInsets.only(top: Space.sm),
                      child: Text(
                        _formatShort(days[index]),
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    );
                  },
                ),
              ),
            ),
            lineBarsData: [
              LineChartBarData(
                spots: [
                  for (var i = 0; i < days.length; i++)
                    FlSpot(i.toDouble(), minutesByDay[i]),
                ],
                isCurved: false,
                barWidth: 2,
                color: colors.primary,
                dotData: const FlDotData(show: false),
                belowBarData: BarAreaData(
                  show: true,
                  color: colors.primary.withValues(alpha: 0.12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatShort(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}.'
      '${date.month.toString().padLeft(2, '0')}';
}
