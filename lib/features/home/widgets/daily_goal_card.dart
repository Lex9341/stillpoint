import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/widgets/app_card.dart';
import '../../../data/models/session_summary.dart';
import '../../../data/repositories/app_preferences_repository.dart';
import '../../../data/repositories/session_repository.dart';

const dailyGoalOptions = [0, 15, 30, 45, 60, 90, 120, 180, 240];

/// Shared by this card and the settings screen.
Future<void> pickDailyGoal(BuildContext context) async {
  final preferences = AppPreferencesRepository.instance;
  final l10n = context.l10n;
  final selected = await showModalBottomSheet<int>(
    context: context,
    showDragHandle: true,
    builder: (context) => SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final minutes in dailyGoalOptions)
              ListTile(
                title: Text(
                  minutes == 0 ? l10n.dailyGoalOff : l10n.minutesValue(minutes),
                ),
                trailing: preferences.dailyGoalMinutes == minutes
                    ? const Icon(Icons.check)
                    : null,
                onTap: () => Navigator.pop(context, minutes),
              ),
          ],
        ),
      ),
    ),
  );
  if (selected != null) await preferences.setDailyGoalMinutes(selected);
}

/// Today's progress toward the daily goal plus the current streak - the
/// first thing on the home screen, so every visit shows where the day stands.
class DailyGoalCard extends StatefulWidget {
  const DailyGoalCard({super.key});

  @override
  State<DailyGoalCard> createState() => _DailyGoalCardState();
}

class _DailyGoalCardState extends State<DailyGoalCard> {
  late Future<SessionStatistics> _stats;

  @override
  void initState() {
    super.initState();
    _stats = SessionRepository.instance.getStatistics();
    SessionRepository.instance.addListener(_reload);
  }

  @override
  void dispose() {
    SessionRepository.instance.removeListener(_reload);
    super.dispose();
  }

  void _reload() {
    if (!mounted) return;
    setState(() {
      _stats = SessionRepository.instance.getStatistics();
    });
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: AppPreferencesRepository.instance,
    builder: (context, _) => FutureBuilder<SessionStatistics>(
      future: _stats,
      builder: (context, snapshot) {
        final l10n = context.l10n;
        final theme = Theme.of(context);
        final goal = AppPreferencesRepository.instance.dailyGoalMinutes;
        final todayMinutes = (snapshot.data?.todaySeconds ?? 0) ~/ 60;
        final streak = snapshot.data?.currentStreakDays ?? 0;
        final progress = goal == 0
            ? 0.0
            : (todayMinutes / goal).clamp(0.0, 1.0);
        final reached = goal > 0 && todayMinutes >= goal;
        final headline = goal == 0
            ? l10n.focusedTodayValue(todayMinutes)
            : l10n.goalProgress(todayMinutes, goal);
        final detail = goal == 0
            ? l10n.setDailyGoal
            : reached
            ? l10n.goalReached
            : l10n.goalRemaining(goal - todayMinutes);
        return AppCard(
          child: InkWell(
            borderRadius: BorderRadius.circular(Radii.lg),
            onTap: () => pickDailyGoal(context),
            child: Row(
              children: [
                SizedBox.square(
                  dimension: 64,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 7,
                        strokeCap: StrokeCap.round,
                        backgroundColor:
                            theme.colorScheme.surfaceContainerHighest,
                      ),
                      Center(
                        child: Icon(
                          reached ? Icons.check_rounded : Icons.flag_outlined,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: Space.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.today, style: theme.textTheme.bodyMedium),
                      const SizedBox(height: Space.xs / 2),
                      Text(headline, style: theme.textTheme.titleLarge),
                      const SizedBox(height: Space.xs / 2),
                      Text(detail, style: theme.textTheme.bodyMedium),
                    ],
                  ),
                ),
                if (streak > 0) ...[
                  const SizedBox(width: Space.md),
                  Column(
                    children: [
                      Icon(
                        Icons.local_fire_department_rounded,
                        color: theme.colorScheme.tertiary,
                      ),
                      Text(
                        l10n.streakDaysValue(streak),
                        style: theme.textTheme.labelLarge,
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        );
      },
    ),
  );
}
