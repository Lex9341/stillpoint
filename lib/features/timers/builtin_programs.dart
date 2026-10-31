import '../../core/time/timer_program.dart';
import '../../l10n/generated/app_localizations.dart';

/// Ready-made templates. Built per locale (names are translated), never
/// stored: favorites refer to them by their stable `builtin:` id, and
/// editing one saves a user copy.
List<TimerProgram> builtInPrograms(AppLocalizations l10n) {
  TimerStage s(StageKind kind, int seconds, [String name = '']) =>
      TimerStage(name: name, kind: kind, seconds: seconds);
  TimerProgram countdown(
    String id,
    String name,
    int seconds,
    ProgramCategory category,
    String icon, {
    List<int> warnings = const [],
    String description = '',
  }) => TimerProgram.countdown(
    id: 'builtin:$id',
    name: name,
    seconds: seconds,
    category: category,
    icon: icon,
    warnings: warnings,
  ).copyWith(description: description);

  return [
    TimerProgram.pomodoro(
      id: 'builtin:pomodoro',
      name: l10n.tplPomodoro,
      warnings: const [60],
    ).copyWith(description: l10n.tplPomodoroDesc),
    TimerProgram.pomodoro(
      id: 'builtin:deep_work',
      name: l10n.tplDeepWork,
      workSeconds: 50 * 60,
      shortBreakSeconds: 10 * 60,
      longBreakSeconds: 0,
      sessionsBeforeLong: 3,
    ).copyWith(description: l10n.tplDeepWorkDesc),
    TimerProgram(
      id: 'builtin:study',
      name: l10n.tplStudy,
      mode: TimerMode.scenario,
      category: ProgramCategory.study,
      icon: 'study',
      description: l10n.tplStudyDesc,
      warnings: const [60],
      blocks: [
        StageBlock(
          repeat: 3,
          stages: [
            s(StageKind.work, 45 * 60, l10n.stageLearn),
            s(StageKind.rest, 10 * 60),
          ],
        ),
        StageBlock(stages: [s(StageKind.work, 15 * 60, l10n.stageReview)]),
      ],
    ),
    TimerProgram(
      id: 'builtin:hiit',
      name: l10n.tplHiit,
      mode: TimerMode.interval,
      category: ProgramCategory.sport,
      icon: 'sport',
      description: l10n.tplHiitDesc,
      blocks: [
        StageBlock(stages: [s(StageKind.prepare, 2 * 60, l10n.stageWarmUp)]),
        StageBlock(
          repeat: 10,
          stages: [s(StageKind.work, 40), s(StageKind.rest, 20)],
        ),
        StageBlock(stages: [s(StageKind.cooldown, 3 * 60, l10n.stageCooldown)]),
      ],
    ),
    TimerProgram(
      id: 'builtin:tabata',
      name: l10n.tplTabata,
      mode: TimerMode.interval,
      category: ProgramCategory.sport,
      icon: 'sport',
      description: l10n.tplTabataDesc,
      blocks: [
        StageBlock(stages: [s(StageKind.prepare, 10)]),
        StageBlock(
          repeat: 8,
          stages: [s(StageKind.work, 20), s(StageKind.rest, 10)],
        ),
      ],
    ),
    TimerProgram(
      id: 'builtin:strength',
      name: l10n.tplStrength,
      mode: TimerMode.interval,
      category: ProgramCategory.sport,
      icon: 'sport',
      description: l10n.tplStrengthDesc,
      autoAdvance: false,
      blocks: [
        StageBlock(
          repeat: 5,
          stages: [s(StageKind.work, 60, l10n.stageSet), s(StageKind.rest, 90)],
        ),
      ],
    ),
    countdown(
      'eggs',
      l10n.tplEggs,
      9 * 60,
      ProgramCategory.cooking,
      'cooking',
      warnings: const [60],
      description: l10n.tplEggsDesc,
    ),
    countdown('tea', l10n.tplTea, 4 * 60, ProgramCategory.cooking, 'cooking'),
    countdown(
      'pasta',
      l10n.tplPasta,
      10 * 60,
      ProgramCategory.cooking,
      'cooking',
      warnings: const [60],
    ),
    TimerProgram(
      id: 'builtin:breathing',
      name: l10n.tplBreathing,
      mode: TimerMode.scenario,
      category: ProgramCategory.meditation,
      icon: 'meditation',
      description: l10n.tplBreathingDesc,
      blocks: [
        StageBlock(
          repeat: 8,
          stages: [
            s(StageKind.work, 4, l10n.stageInhale),
            s(StageKind.rest, 4, l10n.stageHold),
            s(StageKind.work, 4, l10n.stageExhale),
            s(StageKind.rest, 4, l10n.stageHold),
          ],
        ),
      ],
    ),
    TimerProgram(
      id: 'builtin:meditation',
      name: l10n.tplMeditation,
      mode: TimerMode.scenario,
      category: ProgramCategory.meditation,
      icon: 'meditation',
      description: l10n.tplMeditationDesc,
      blocks: [
        StageBlock(
          stages: [
            s(StageKind.prepare, 60, l10n.stageSettle),
            s(StageKind.work, 8 * 60, l10n.stageMeditate),
            s(StageKind.cooldown, 60, l10n.stageReturn),
          ],
        ),
      ],
    ),
    countdown(
      'nap',
      l10n.tplNap,
      20 * 60,
      ProgramCategory.sleep,
      'sleep',
      description: l10n.tplNapDesc,
    ),
    countdown(
      'sleep',
      l10n.tplSleep,
      30 * 60,
      ProgramCategory.sleep,
      'sleep',
      description: l10n.tplSleepDesc,
    ),
    TimerProgram(
      id: 'builtin:morning',
      name: l10n.tplMorning,
      mode: TimerMode.scenario,
      category: ProgramCategory.home,
      icon: 'morning',
      description: l10n.tplMorningDesc,
      blocks: [
        StageBlock(
          stages: [
            s(StageKind.work, 5 * 60, l10n.stageStretch),
            s(StageKind.work, 5 * 60, l10n.stagePlanDay),
            s(StageKind.work, 10 * 60, l10n.stageRead),
          ],
        ),
      ],
    ),
    TimerProgram(
      id: 'builtin:game_rounds',
      name: l10n.tplGameRounds,
      mode: TimerMode.interval,
      category: ProgramCategory.games,
      icon: 'games',
      description: l10n.tplGameRoundsDesc,
      autoAdvance: false,
      warnings: const [30],
      blocks: [
        StageBlock(
          repeat: 3,
          stages: [
            s(StageKind.work, 3 * 60, l10n.stageRound),
            s(StageKind.rest, 60),
          ],
        ),
      ],
    ),
    countdown(
      'cleaning',
      l10n.tplCleaning,
      15 * 60,
      ProgramCategory.home,
      'home',
      description: l10n.tplCleaningDesc,
    ),
  ];
}
