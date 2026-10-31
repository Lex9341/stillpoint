import 'package:flutter/material.dart';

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
            const SizedBox(height: Space.xxl),
            LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth >= 520
                    ? (constraints.maxWidth - 12) / 2
                    : constraints.maxWidth;
                return Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _MetricCard(
                      width: width,
                      label: context.l10n.today,
                      value: formatDuration(
                        data.stats.todaySeconds,
                        context.l10n,
                      ),
                    ),
                    _MetricCard(
                      width: width,
                      label: context.l10n.week,
                      value: formatDuration(
                        data.stats.weekSeconds,
                        context.l10n,
                      ),
                    ),
                    _MetricCard(
                      width: width,
                      label: context.l10n.month,
                      value: formatDuration(
                        data.stats.monthSeconds,
                        context.l10n,
                      ),
                    ),
                    _MetricCard(
                      width: width,
                      label: context.l10n.allTime,
                      value: formatDuration(
                        data.stats.totalSeconds,
                        context.l10n,
                      ),
                    ),
                    _MetricCard(
                      width: width,
                      label: data.stats.bestDay == null
                          ? context.l10n.bestDay
                          : context.l10n.bestDayWithDate(
                              formatDate(data.stats.bestDay!),
                            ),
                      value: formatDuration(
                        data.stats.bestDaySeconds,
                        context.l10n,
                      ),
                    ),
                    _MetricCard(
                      width: width,
                      label: context.l10n.averagePerActiveDay,
                      value: formatDuration(
                        data.stats.averagePerDaySeconds,
                        context.l10n,
                      ),
                    ),
                    _MetricCard(
                      width: width,
                      label: context.l10n.sessions,
                      value: '${data.stats.sessionCount}',
                    ),
                    _MetricCard(
                      width: width,
                      label: context.l10n.partialSessions,
                      value: '${data.stats.partialCount}',
                    ),
                    _MetricCard(
                      width: width,
                      label: context.l10n.currentStreak,
                      value: context.l10n.streakDaysValue(
                        data.stats.currentStreakDays,
                      ),
                    ),
                    _MetricCard(
                      width: width,
                      label: context.l10n.bestStreak,
                      value: context.l10n.streakDaysValue(
                        data.stats.bestStreakDays,
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: Space.xxl),
            SectionTitle(context.l10n.week),
            const SizedBox(height: Space.md),
            WeeklyFocusChart(byDay: data.stats.byDay),
            const SizedBox(height: Space.xxl),
            SectionTitle(context.l10n.dailyFocusTime),
            const SizedBox(height: Space.md),
            DailyFocusChart(byDay: data.stats.byDay),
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
        );
      },
    ),
  );
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.width,
    required this.label,
    required this.value,
  });
  final double width;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    child: AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: Space.sm),
          Text(value, style: Theme.of(context).textTheme.headlineSmall),
        ],
      ),
    ),
  );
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
}
