import '../../core/time/runs.dart';
import '../../core/time/timer_program.dart';

enum ActivityMode { countdown, stopwatch, pomodoro, interval, scenario }

ActivityMode activityModeOf(TimerMode mode) => switch (mode) {
  TimerMode.countdown => ActivityMode.countdown,
  TimerMode.pomodoro => ActivityMode.pomodoro,
  TimerMode.interval => ActivityMode.interval,
  TimerMode.scenario => ActivityMode.scenario,
};

/// One finished or stopped toolkit run in history. The measured fields
/// (times, durations, stages) come from the engine; [note], [rating],
/// [category] and [name] are the user's own and editable afterwards, kept
/// apart from the measurements on purpose: the timer can tell how long
/// something took, not how well it went.
class ActivityRecord {
  const ActivityRecord({
    required this.id,
    required this.name,
    required this.mode,
    required this.category,
    required this.startedAt,
    required this.endedAt,
    required this.activeSeconds,
    required this.reason,
    this.plannedSeconds,
    this.workSeconds = 0,
    this.stagesCompleted = 0,
    this.stagesPlanned,
    this.programId,
    this.project,
    this.task,
    this.laps = const [],
    this.note = '',
    this.rating,
  });

  static const maxNoteLength = 500;

  final String id;
  final String name;
  final ActivityMode mode;
  final ProgramCategory category;
  final DateTime startedAt;
  final DateTime endedAt;

  /// Null for stopwatches and programs repeating until stopped.
  final int? plannedSeconds;

  /// Time actually spent running (pauses and skipped parts excluded).
  final int activeSeconds;

  /// Work / plain-timer part of [activeSeconds].
  final int workSeconds;
  final int stagesCompleted;
  final int? stagesPlanned;
  final RunEndReason reason;
  final String? programId;
  final String? project;
  final String? task;

  /// Stopwatch laps, cumulative milliseconds.
  final List<int> laps;
  final String note;

  /// The user's own 1-5 assessment, if they gave one.
  final int? rating;

  bool get completed => reason == RunEndReason.completed;

  ActivityRecord copyWith({
    String? name,
    ProgramCategory? category,
    String? project,
    String? note,
    int? rating,
    bool clearRating = false,
  }) => ActivityRecord(
    id: id,
    name: name ?? this.name,
    mode: mode,
    category: category ?? this.category,
    startedAt: startedAt,
    endedAt: endedAt,
    plannedSeconds: plannedSeconds,
    activeSeconds: activeSeconds,
    workSeconds: workSeconds,
    stagesCompleted: stagesCompleted,
    stagesPlanned: stagesPlanned,
    reason: reason,
    programId: programId,
    project: project ?? this.project,
    task: task,
    laps: laps,
    note: note ?? this.note,
    rating: clearRating ? null : rating ?? this.rating,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'mode': mode.name,
    'category': category.name,
    'startedAt': startedAt.toUtc().toIso8601String(),
    'endedAt': endedAt.toUtc().toIso8601String(),
    if (plannedSeconds != null) 'plannedSeconds': plannedSeconds,
    'activeSeconds': activeSeconds,
    'workSeconds': workSeconds,
    'stagesCompleted': stagesCompleted,
    if (stagesPlanned != null) 'stagesPlanned': stagesPlanned,
    'reason': reason.name,
    if (programId != null) 'programId': programId,
    if (project != null) 'project': project,
    if (task != null) 'task': task,
    if (laps.isNotEmpty) 'laps': laps,
    if (note.isNotEmpty) 'note': note,
    if (rating != null) 'rating': rating,
  };

  /// Strict: used for storage and for imported files alike. Throws
  /// [FormatException] on any missing or out-of-range value.
  factory ActivityRecord.fromJson(Map<String, dynamic> json) {
    T req<T>(String key) {
      final value = json[key];
      if (value is! T) throw FormatException('activity.$key');
      return value;
    }

    int nonNegative(String key, {int max = 1 << 31}) {
      final value = req<int>(key);
      if (value < 0 || value > max) throw FormatException('activity.$key');
      return value;
    }

    int? optionalInt(String key) {
      final value = json[key];
      if (value == null) return null;
      if (value is! int || value < 0) throw FormatException('activity.$key');
      return value;
    }

    String? optionalText(String key, int max) {
      final value = json[key];
      if (value is! String || value.isEmpty) return null;
      return value.length > max ? value.substring(0, max) : value;
    }

    final started = DateTime.tryParse(req<String>('startedAt'));
    final ended = DateTime.tryParse(req<String>('endedAt'));
    if (started == null || ended == null || ended.isBefore(started)) {
      throw const FormatException('activity.dates');
    }
    final id = req<String>('id');
    if (id.isEmpty || id.length > 64) {
      throw const FormatException('activity.id');
    }
    final rating = optionalInt('rating');
    return ActivityRecord(
      id: id,
      name: optionalText('name', ProgramLimits.maxNameLength) ?? '',
      mode: ActivityMode.values.byName(req<String>('mode')),
      category: ProgramCategory.values.firstWhere(
        (c) => c.name == json['category'],
        orElse: () => ProgramCategory.other,
      ),
      startedAt: started.toLocal(),
      endedAt: ended.toLocal(),
      plannedSeconds: optionalInt('plannedSeconds'),
      activeSeconds: nonNegative('activeSeconds'),
      workSeconds: optionalInt('workSeconds') ?? 0,
      stagesCompleted: optionalInt('stagesCompleted') ?? 0,
      stagesPlanned: optionalInt('stagesPlanned'),
      reason: RunEndReason.values.byName(req<String>('reason')),
      programId: optionalText('programId', 64),
      project: optionalText('project', ProgramLimits.maxNameLength),
      task: optionalText('task', ProgramLimits.maxNameLength),
      laps: [
        for (final lap in json['laps'] as List? ?? const [])
          if (lap is int && lap >= 0) lap,
      ],
      note: optionalText('note', maxNoteLength) ?? '',
      rating: rating?.clamp(1, 5),
    );
  }

  /// Builds the history entry for a run that just ended.
  static ActivityRecord fromRun(
    ActiveRun run,
    DateTime now, {
    required int activeSeconds,
    int workSeconds = 0,
    int stagesCompleted = 0,
    int? stagesPlanned,
    int? plannedSeconds,
  }) {
    final startedAt = run.startedAt ?? run.createdAt;
    final endedAt = run.endedAt ?? now;
    return switch (run) {
      ProgramRun() => ActivityRecord(
        id: run.id,
        name: run.name,
        mode: activityModeOf(run.program.mode),
        category: run.program.category,
        startedAt: startedAt,
        endedAt: endedAt.isBefore(startedAt) ? startedAt : endedAt,
        plannedSeconds: plannedSeconds,
        activeSeconds: activeSeconds,
        workSeconds: workSeconds,
        stagesCompleted: stagesCompleted,
        stagesPlanned: stagesPlanned,
        reason: run.endReason ?? RunEndReason.stopped,
        programId: run.program.id,
        project: run.project,
        task: run.task,
      ),
      StopwatchRun() => ActivityRecord(
        id: run.id,
        name: run.name,
        mode: ActivityMode.stopwatch,
        category: ProgramCategory.other,
        startedAt: startedAt,
        endedAt: endedAt.isBefore(startedAt) ? startedAt : endedAt,
        activeSeconds: activeSeconds,
        reason: run.endReason ?? RunEndReason.stopped,
        laps: List.of(run.laps),
      ),
    };
  }
}
