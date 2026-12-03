import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/widgets/app_card.dart';
import '../../../data/models/achievement.dart';
import '../../../l10n/generated/app_localizations.dart';

String achievementTitle(AchievementId id, AppLocalizations l10n) =>
    switch (id) {
      AchievementId.firstFocus => l10n.achFirstFocus,
      AchievementId.sessions10 => l10n.achSessions10,
      AchievementId.sessions50 => l10n.achSessions50,
      AchievementId.sessions100 => l10n.achSessions100,
      AchievementId.hours1 => l10n.achHours1,
      AchievementId.hours10 => l10n.achHours10,
      AchievementId.hours50 => l10n.achHours50,
      AchievementId.hours100 => l10n.achHours100,
      AchievementId.streak3 => l10n.achStreak3,
      AchievementId.streak7 => l10n.achStreak7,
      AchievementId.streak30 => l10n.achStreak30,
      AchievementId.deepWork => l10n.achDeepWork,
      AchievementId.earlyBird => l10n.achEarlyBird,
      AchievementId.nightOwl => l10n.achNightOwl,
      AchievementId.goalWeek => l10n.achGoalWeek,
    };

String achievementDescription(AchievementId id, AppLocalizations l10n) =>
    switch (id) {
      AchievementId.firstFocus => l10n.achFirstFocusDesc,
      AchievementId.sessions10 => l10n.achSessions10Desc,
      AchievementId.sessions50 => l10n.achSessions50Desc,
      AchievementId.sessions100 => l10n.achSessions100Desc,
      AchievementId.hours1 => l10n.achHours1Desc,
      AchievementId.hours10 => l10n.achHours10Desc,
      AchievementId.hours50 => l10n.achHours50Desc,
      AchievementId.hours100 => l10n.achHours100Desc,
      AchievementId.streak3 => l10n.achStreak3Desc,
      AchievementId.streak7 => l10n.achStreak7Desc,
      AchievementId.streak30 => l10n.achStreak30Desc,
      AchievementId.deepWork => l10n.achDeepWorkDesc,
      AchievementId.earlyBird => l10n.achEarlyBirdDesc,
      AchievementId.nightOwl => l10n.achNightOwlDesc,
      AchievementId.goalWeek => l10n.achGoalWeekDesc,
    };

IconData achievementIcon(AchievementId id) => switch (id) {
  AchievementId.firstFocus => Icons.flag_rounded,
  AchievementId.sessions10 ||
  AchievementId.sessions50 ||
  AchievementId.sessions100 => Icons.check_circle_rounded,
  AchievementId.hours1 ||
  AchievementId.hours10 ||
  AchievementId.hours50 ||
  AchievementId.hours100 => Icons.hourglass_bottom_rounded,
  AchievementId.streak3 ||
  AchievementId.streak7 ||
  AchievementId.streak30 => Icons.local_fire_department_rounded,
  AchievementId.deepWork => Icons.psychology_rounded,
  AchievementId.earlyBird => Icons.wb_twilight_rounded,
  AchievementId.nightOwl => Icons.nightlight_round,
  AchievementId.goalWeek => Icons.emoji_events_rounded,
};

class AchievementsSection extends StatelessWidget {
  const AchievementsSection({required this.achievements, super.key});

  final List<AchievementProgress> achievements;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return AppCard(
      padding: const EdgeInsets.symmetric(
        horizontal: Space.sm,
        vertical: Space.sm,
      ),
      child: Column(
        children: [
          for (final achievement in achievements)
            ListTile(
              leading: CircleAvatar(
                backgroundColor: achievement.unlocked
                    ? theme.colorScheme.primary.withValues(alpha: 0.18)
                    : theme.colorScheme.surfaceContainerHighest,
                child: Icon(
                  achievementIcon(achievement.id),
                  color: achievement.unlocked
                      ? theme.colorScheme.primary
                      : theme.colorScheme.outline,
                ),
              ),
              title: Text(achievementTitle(achievement.id, l10n)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(achievementDescription(achievement.id, l10n)),
                  if (!achievement.unlocked && achievement.target > 1) ...[
                    const SizedBox(height: Space.sm),
                    LinearProgressIndicator(
                      value: achievement.fraction,
                      borderRadius: BorderRadius.circular(Radii.sm),
                    ),
                  ],
                ],
              ),
              trailing: achievement.unlocked
                  ? Icon(
                      Icons.verified_rounded,
                      color: theme.colorScheme.primary,
                    )
                  : achievement.target > 1
                  ? Text('${achievement.current}/${achievement.target}')
                  : null,
            ),
        ],
      ),
    );
  }
}
