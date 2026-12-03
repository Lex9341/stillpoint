import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/utils/time_formatters.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../core/widgets/section_title.dart';
import '../../../data/models/achievement.dart';
import '../../../data/models/session_summary.dart';
import '../../../data/repositories/app_preferences_repository.dart';
import '../../../data/repositories/session_repository.dart';
import '../../history/screens/history_screen.dart';
import '../widgets/achievements_section.dart';
import '../widgets/daily_focus_chart.dart';
import '../widgets/year_heatmap.dart';
import '../widgets/tag_breakdown.dart';
import '../widgets/week_share_card.dart';
import '../widgets/weekly_focus_chart.dart';

class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key});

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  late Future<_StatsData> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
    SessionRepository.instance.addListener(_reload);
  }

  @override
  void dispose() {
    SessionRepository.instance.removeListener(_reload);
    super.dispose();
  }

  void _reload() {
    if (!mounted) return;
    // Refresh only when the source data actually changes, instead of
    // re-scanning SharedPreferences on every widget rebuild.
    setState(() {
      _future = _load();
    });
  }

  Future<_StatsData> _load() async {
    final stats = await SessionRepository.instance.getStatistics();
    final all = await SessionRepository.instance.getAllSessions();
    return _StatsData(
      stats: stats,
      sessions: all.take(10).toList(),
      allSessions: all,
      achievements: Achievements.evaluate(
        sessions: all,
        stats: stats,
        dailyGoalMinutes: AppPreferencesRepository.instance.dailyGoalMinutes,
      ),
    );
  }

  @override
  Widget build(BuildContext context) => ResponsiveScaffold(
    child: FutureBuilder<_StatsData>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return AppCard(
            child: Text(
              context.l10n.statsLoadFailed,
              textAlign: TextAlign.center,
            ),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final data = snapshot.data!;
        return ListView(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    context.l10n.stats,
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                ),
                if (data.stats.weekSeconds > 0)
                  IconButton.filledTonal(
                    tooltip: context.l10n.shareWeek,
                    icon: const Icon(Icons.ios_share_rounded),
                    onPressed: () => shareWeek(context, data.stats),
                  ),
              ],
            ),
            const SizedBox(height: Space.sm),
            Text(
              context.l10n.statsDescription,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: Space.xl),
            if (data.isEmpty)
              const _EmptyStats()
            else ...[
              _TodayHero(stats: data.stats),
              const SizedBox(height: Space.md),
              LayoutBuilder(
                builder: (context, constraints) {
                  // Two compact tiles per row on a phone, three on wider
                  // screens - the old one-number-per-card list needed
                  // five screens of scrolling.
                  final columns = constraints.maxWidth >= 520 ? 3 : 2;
                  final width =
                      (constraints.maxWidth - Space.md * (columns - 1)) /
                      columns;
                  final l10n = context.l10n;
                  final stats = data.stats;
                  String time(int seconds) => formatDuration(seconds, l10n);
                  final tiles = [
                    for (final (icon, label, value) in [
                      (
                        Icons.date_range_rounded,
                        l10n.week,
                        time(stats.weekSeconds),
                      ),
                      (
                        Icons.calendar_month_rounded,
                        l10n.month,
                        time(stats.monthSeconds),
                      ),
                      (
                        Icons.all_inclusive_rounded,
                        l10n.allTime,
                        time(stats.totalSeconds),
                      ),
                      (
                        Icons.emoji_events_outlined,
                        stats.bestDay == null
                            ? l10n.bestDay
                            : l10n.bestDayWithDate(formatDate(stats.bestDay!)),
                        time(stats.bestDaySeconds),
                      ),
                      (
                        Icons.speed_rounded,
                        l10n.averagePerActiveDay,
                        time(stats.averagePerDaySeconds),
                      ),
                      (
                        Icons.military_tech_outlined,
                        l10n.bestStreak,
                        l10n.streakDaysValue(stats.bestStreakDays),
                      ),
                      (
                        Icons.check_circle_outline_rounded,
                        l10n.sessions,
                        '${stats.sessionCount}',
                      ),
                      (
                        Icons.timelapse_rounded,
                        l10n.partialSessions,
                        '${stats.partialCount}',
                      ),
                    ])
                      _MetricTile(
                        width: width,
                        icon: icon,
                        label: label,
                        value: value,
                      ),
                  ];
                  // Rows of equal height, even when a label wraps.
                  return Column(
                    children: [
                      for (var r = 0; r < tiles.length; r += columns) ...[
                        if (r > 0) const SizedBox(height: Space.md),
                        IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              for (var c = r; c < r + columns; c++) ...[
                                if (c > r) const SizedBox(width: Space.md),
                                if (c < tiles.length)
                                  tiles[c]
                                else
                                  SizedBox(width: width),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ],
                  );
                },
              ),
            ],
            if (!data.isEmpty) ...[
              const SizedBox(height: Space.xxl),
              SectionTitle(context.l10n.week),
              const SizedBox(height: Space.md),
              WeeklyFocusChart(byDay: data.stats.byDay),
              const SizedBox(height: Space.xxl),
              SectionTitle(context.l10n.dailyFocusTime),
              const SizedBox(height: Space.md),
              DailyFocusChart(byDay: data.stats.byDay),
              const SizedBox(height: Space.xxl),
              SectionTitle(context.l10n.yearHeatmapTitle),
              const SizedBox(height: Space.md),
              YearHeatmap(
                byDay: data.stats.byDay,
                sessions: data.allSessions,
                protectedDays: data.stats.protectedDays,
              ),
            ],
            if (data.allSessions.any((session) => session.tag != null)) ...[
              const SizedBox(height: Space.xxl),
              SectionTitle(context.l10n.byTagTitle),
              const SizedBox(height: Space.md),
              TagBreakdown(sessions: data.allSessions),
            ],
            const SizedBox(height: Space.xxl),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(child: SectionTitle(context.l10n.achievementsTitle)),
                Text(
                  context.l10n.achievementsProgress(
                    data.achievements.where((a) => a.unlocked).length,
                    data.achievements.length,
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.md),
            AchievementsSection(achievements: data.achievements),
            if (!data.isEmpty) ...[
              const SizedBox(height: Space.xxl),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(child: SectionTitle(context.l10n.latestSessions)),
                  TextButton(
                    onPressed: () => Navigator.of(context).push<void>(
                      MaterialPageRoute(builder: (_) => const HistoryScreen()),
                    ),
                    child: Text(context.l10n.viewAll),
                  ),
                ],
              ),
              if (data.sessions.isEmpty)
                AppCard(
                  child: Text(
                    context.l10n.noSessionsYet,
                    textAlign: TextAlign.center,
                  ),
                )
              else
                AppCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Space.lg,
                    vertical: Space.sm,
                  ),
                  child: Column(
                    children: [
                      for (
                        var index = 0;
                        index < data.sessions.length;
                        index++
                      ) ...[
                        _StatsSessionRow(session: data.sessions[index]),
                        if (index < data.sessions.length - 1)
                          const Divider(height: 1),
                      ],
                    ],
                  ),
                ),
            ],
          ],
        );
      },
    ),
  );
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.width,
    required this.icon,
    required this.label,
    required this.value,
  });
  final double width;
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: width,
      child: AppCard(
        padding: const EdgeInsets.all(Space.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 18, color: theme.colorScheme.primary),
            const SizedBox(height: Space.sm),
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: Space.xs / 2),
            Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

/// Today first and big, with the streak and the daily goal next to it.
class _TodayHero extends StatelessWidget {
  const _TodayHero({required this.stats});
  final SessionStatistics stats;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final goal = AppPreferencesRepository.instance.dailyGoalMinutes;
    final done = stats.todaySeconds ~/ 60;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(l10n.today, style: theme.textTheme.bodyMedium),
              ),
              if (stats.currentStreakDays > 0)
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primaryContainer,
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
                          Icons.local_fire_department_rounded,
                          size: 16,
                          color: theme.colorScheme.onPrimaryContainer,
                        ),
                        const SizedBox(width: Space.xs),
                        Text(
                          l10n.streakDaysValue(stats.currentStreakDays),
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer,
                          ),
                        ),
                        if (stats.protectedDays.isNotEmpty) ...[
                          const SizedBox(width: Space.xs),
                          Tooltip(
                            message: l10n.streakProtected,
                            child: Icon(
                              Icons.ac_unit_rounded,
                              size: 16,
                              semanticLabel: l10n.streakProtected,
                              color: theme.colorScheme.onPrimaryContainer,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: Space.sm),
          Text(
            formatDuration(stats.todaySeconds, l10n),
            style: theme.textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          if (goal > 0) ...[
            const SizedBox(height: Space.md),
            ClipRRect(
              borderRadius: BorderRadius.circular(Radii.sm),
              child: LinearProgressIndicator(
                value: (done / goal).clamp(0.0, 1.0),
                minHeight: 8,
              ),
            ),
            const SizedBox(height: Space.xs),
            Text(
              done >= goal ? l10n.goalReached : l10n.goalProgress(done, goal),
              style: theme.textTheme.bodySmall,
            ),
          ],
        ],
      ),
    );
  }
}

class _EmptyStats extends StatelessWidget {
  const _EmptyStats();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppCard(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: Space.xl),
        child: Column(
          children: [
            Icon(
              Icons.insights_rounded,
              size: 48,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(height: Space.md),
            Text(
              context.l10n.noSessionsYet,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: Space.xs),
            Text(
              context.l10n.completedTimeEmpty,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

class _StatsSessionRow extends StatelessWidget {
  const _StatsSessionRow({required this.session});
  final SessionSummary session;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Icon(
      session.type.name == 'focus'
          ? Icons.center_focus_strong
          : Icons.timer_outlined,
    ),
    title: Text(formatDate(session.date)),
    subtitle: Text(
      session.isFinished ? context.l10n.finished : context.l10n.partial,
    ),
    trailing: Text(
      session.isFinished
          ? formatDuration(session.completedSeconds, context.l10n)
          : '${formatDuration(session.completedSeconds, context.l10n)} / ${formatDuration(session.plannedSeconds, context.l10n)}',
      style: Theme.of(context).textTheme.titleLarge,
    ),
  );
}

class _StatsData {
  const _StatsData({
    required this.stats,
    required this.sessions,
    required this.allSessions,
    required this.achievements,
  });
  final SessionStatistics stats;
  final List<SessionSummary> sessions;
  final List<SessionSummary> allSessions;
  final List<AchievementProgress> achievements;

  bool get isEmpty => allSessions.isEmpty && stats.totalSeconds == 0;
}
