import 'package:material_ui/material_ui.dart';

import '../../core/theme/tokens.dart';
import '../../core/time/runs.dart';
import '../../core/time/timer_program.dart';
import '../../data/models/activity_record.dart';
import '../../data/repositories/toolkit_settings_repository.dart';
import '../../l10n/generated/app_localizations.dart';

/// Every user-visible name of a toolkit concept, in one place, so screens,
/// notifications and exports all say the same thing.

String stageKindLabel(StageKind kind, AppLocalizations l10n) => switch (kind) {
  StageKind.timer => l10n.stageTimer,
  StageKind.prepare => l10n.stagePrepare,
  StageKind.work => l10n.stageWork,
  StageKind.rest => l10n.stageRest,
  StageKind.longRest => l10n.stageLongRest,
  StageKind.cooldown => l10n.stageCooldown,
};

String stageLabel(TimerStage stage, AppLocalizations l10n) =>
    stage.name.isNotEmpty ? stage.name : stageKindLabel(stage.kind, l10n);

String timerModeLabel(TimerMode mode, AppLocalizations l10n) => switch (mode) {
  TimerMode.countdown => l10n.modeCountdown,
  TimerMode.pomodoro => l10n.modePomodoro,
  TimerMode.interval => l10n.modeInterval,
  TimerMode.scenario => l10n.modeScenario,
};

String toolkitModeLabel(ToolkitMode mode, AppLocalizations l10n) =>
    switch (mode) {
      ToolkitMode.countdown => l10n.modeCountdown,
      ToolkitMode.stopwatch => l10n.modeStopwatch,
      ToolkitMode.pomodoro => l10n.modePomodoro,
      ToolkitMode.interval => l10n.modeInterval,
      ToolkitMode.multi => l10n.modeMulti,
    };

String activityModeLabel(ActivityMode mode, AppLocalizations l10n) =>
    switch (mode) {
      ActivityMode.countdown => l10n.modeCountdown,
      ActivityMode.stopwatch => l10n.modeStopwatch,
      ActivityMode.pomodoro => l10n.modePomodoro,
      ActivityMode.interval => l10n.modeInterval,
      ActivityMode.scenario => l10n.modeScenario,
    };

String categoryLabel(ProgramCategory category, AppLocalizations l10n) =>
    switch (category) {
      ProgramCategory.work => l10n.categoryWork,
      ProgramCategory.study => l10n.categoryStudy,
      ProgramCategory.sport => l10n.categorySport,
      ProgramCategory.cooking => l10n.categoryCooking,
      ProgramCategory.rest => l10n.categoryRest,
      ProgramCategory.sleep => l10n.categorySleep,
      ProgramCategory.meditation => l10n.categoryMeditation,
      ProgramCategory.games => l10n.categoryGames,
      ProgramCategory.home => l10n.categoryHome,
      ProgramCategory.other => l10n.categoryOther,
    };

IconData categoryIcon(ProgramCategory category) => switch (category) {
  ProgramCategory.work => Icons.work_outline_rounded,
  ProgramCategory.study => Icons.menu_book_rounded,
  ProgramCategory.sport => Icons.fitness_center_rounded,
  ProgramCategory.cooking => Icons.restaurant_rounded,
  ProgramCategory.rest => Icons.weekend_outlined,
  ProgramCategory.sleep => Icons.bedtime_outlined,
  ProgramCategory.meditation => Icons.self_improvement_rounded,
  ProgramCategory.games => Icons.sports_esports_outlined,
  ProgramCategory.home => Icons.home_outlined,
  ProgramCategory.other => Icons.timer_outlined,
};

/// Icons a program can pick; unknown keys fall back to a timer.
const programIcons = <String, IconData>{
  'timer': Icons.timer_outlined,
  'pomodoro': Icons.local_fire_department_outlined,
  'study': Icons.menu_book_rounded,
  'sport': Icons.fitness_center_rounded,
  'run': Icons.directions_run_rounded,
  'cooking': Icons.restaurant_rounded,
  'coffee': Icons.coffee_outlined,
  'meditation': Icons.self_improvement_rounded,
  'sleep': Icons.bedtime_outlined,
  'morning': Icons.wb_sunny_outlined,
  'games': Icons.sports_esports_outlined,
  'home': Icons.cleaning_services_outlined,
  'work': Icons.work_outline_rounded,
  'music': Icons.music_note_outlined,
};

IconData programIcon(String key) => programIcons[key] ?? Icons.timer_outlined;

String runDisplayName(ActiveRun run, AppLocalizations l10n) {
  if (run.name.isNotEmpty) return run.name;
  return switch (run) {
    ProgramRun() => timerModeLabel(run.program.mode, l10n),
    StopwatchRun() => l10n.modeStopwatch,
  };
}

String runStatusLabel(RunStatus status, AppLocalizations l10n) =>
    switch (status) {
      RunStatus.ready => l10n.statusReady,
      RunStatus.running => l10n.statusRunning,
      RunStatus.paused => l10n.statusPaused,
      RunStatus.waiting => l10n.statusWaiting,
      RunStatus.finished => l10n.statusFinished,
    };

/// Paired with the status text so state is never told by color alone.
IconData runStatusIcon(RunStatus status) => switch (status) {
  RunStatus.ready => Icons.radio_button_unchecked_rounded,
  RunStatus.running => Icons.play_arrow_rounded,
  RunStatus.paused => Icons.pause_rounded,
  RunStatus.waiting => Icons.hourglass_bottom_rounded,
  RunStatus.finished => Icons.check_rounded,
};

String endReasonLabel(RunEndReason reason, AppLocalizations l10n) =>
    switch (reason) {
      RunEndReason.completed => l10n.reasonCompleted,
      RunEndReason.stopped => l10n.reasonStopped,
      RunEndReason.discarded => l10n.reasonStopped,
      RunEndReason.failed => l10n.reasonFailed,
    };

String soundPackLabel(SoundPack pack, AppLocalizations l10n) => switch (pack) {
  SoundPack.signal => l10n.packSignal,
  SoundPack.minimal => l10n.packMinimal,
  SoundPack.digital => l10n.packDigital,
  SoundPack.soft => l10n.packSoft,
  SoundPack.sport => l10n.packSport,
};

String toolkitEventLabel(ToolkitEvent event, AppLocalizations l10n) =>
    switch (event) {
      ToolkitEvent.start => l10n.eventStart,
      ToolkitEvent.warning => l10n.eventWarning,
      ToolkitEvent.lastSeconds => l10n.eventLastSeconds,
      ToolkitEvent.finish => l10n.eventFinish,
      ToolkitEvent.workStart => l10n.eventWorkStart,
      ToolkitEvent.restStart => l10n.eventRestStart,
    };

String ringStyleLabel(RingStyle style, AppLocalizations l10n) =>
    switch (style) {
      RingStyle.thin => l10n.ringThin,
      RingStyle.thick => l10n.ringThick,
      RingStyle.double => l10n.ringDouble,
      RingStyle.minimal => l10n.ringMinimal,
      RingStyle.glow => l10n.ringGlow,
    };

/// Color of a stage, from the theme, so it follows every theme variant.
Color stageColor(StageKind kind, ColorScheme scheme) => switch (kind) {
  StageKind.work || StageKind.timer => scheme.primary,
  StageKind.rest || StageKind.longRest => scheme.tertiary,
  StageKind.prepare || StageKind.cooldown => scheme.secondary,
};

/// Run colors users pick to tell timers apart; index 0 follows the theme.
List<Color> runPalette(ColorScheme scheme) => [scheme.primary, ...kRunColors];

/// 1:05:09 / 5:09 / 0:09 - tabular figures are applied by the text style.
String formatClock(int totalSeconds) {
  final s = totalSeconds < 0 ? 0 : totalSeconds;
  final h = s ~/ 3600;
  final m = (s % 3600) ~/ 60;
  final sec = s % 60;
  final mm = h > 0 ? m.toString().padLeft(2, '0') : '$m';
  final ss = sec.toString().padLeft(2, '0');
  return h > 0 ? '$h:$mm:$ss' : '$mm:$ss';
}

/// Stopwatch display with hundredths: 1:02:03.45 / 2:03.45.
String formatStopwatch(int ms, {bool hundredths = true}) {
  final base = formatClock(ms ~/ 1000);
  if (!hundredths) return base;
  final cs = (ms % 1000) ~/ 10;
  return '$base.${cs.toString().padLeft(2, '0')}';
}

/// Compact human duration for lists: "1 h 05 min", "25 min", "40 s".
String formatDurationShort(int seconds, AppLocalizations l10n) {
  if (seconds < 60) return l10n.durationSeconds(seconds);
  final h = seconds ~/ 3600;
  final m = (seconds % 3600) ~/ 60;
  if (h == 0) {
    final s = seconds % 60;
    return s == 0
        ? l10n.durationMinutes(m)
        : '${l10n.durationMinutes(m)} ${l10n.durationSeconds(s)}';
  }
  return m == 0
      ? l10n.durationHours(h)
      : '${l10n.durationHours(h)} ${l10n.durationMinutes(m)}';
}
