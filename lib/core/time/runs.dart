import 'dart:math' as math;

import 'clock.dart';
import 'timer_program.dart';

enum RunStatus {
  /// Created, never started.
  ready,
  running,
  paused,

  /// Stage ended on a program without auto-advance; waits for "Next".
  waiting,
  finished,
}

/// [failed]: strict mode ended the run because the phone stayed picked up
/// past the grace period; its time doesn't count toward stats or streaks.
enum RunEndReason { completed, stopped, discarded, failed }

/// Where a program run currently is. Pure data computed from elapsed time.
class RunPosition {
  const RunPosition({
    required this.index,
    required this.stage,
    required this.stageStart,
    required this.stageLength,
    required this.stageElapsed,
    required this.finished,
  });

  final int index;
  final FlatStage stage;
  final Duration stageStart;
  final Duration stageLength;
  final Duration stageElapsed;

  /// The last stage has run out.
  final bool finished;

  Duration get stageRemaining {
    final left = stageLength - stageElapsed;
    return left.isNegative ? Duration.zero : left;
  }

  /// Whole seconds left, rounded up: shows 0:01 until the very end.
  int get remainingSeconds =>
      (stageRemaining.inMilliseconds + 999) ~/ Duration.millisecondsPerSecond;

  double get stageProgress => stageLength.inMilliseconds == 0
      ? 1
      : (stageElapsed.inMilliseconds / stageLength.inMilliseconds).clamp(0, 1);
}

/// Maps elapsed time to a stage. Caches the last stage found and walks
/// forward from it, so per-frame lookups stay O(1) even for programs that
/// repeat forever.
class ProgramCursor {
  ProgramCursor(this.program, this.extraSeconds);

  final TimerProgram program;

  /// Per-stage-index time added (+) or removed (-) during the run.
  final Map<int, int> extraSeconds;

  int _index = 0;
  Duration _start = Duration.zero;

  Duration lengthOf(int index) => Duration(
    seconds: math.max(
      1,
      program.stageAt(index).stage.seconds + (extraSeconds[index] ?? 0),
    ),
  );

  void invalidate() {
    _index = 0;
    _start = Duration.zero;
  }

  Duration startOf(int index) {
    if (index < _index) invalidate();
    var start = _start;
    for (var i = _index; i < index; i++) {
      start += lengthOf(i);
    }
    return start;
  }

  RunPosition locate(Duration elapsed) {
    if (elapsed < _start) invalidate();
    final count = program.stageCount;
    while (true) {
      final length = lengthOf(_index);
      final end = _start + length;
      final last = count != null && _index >= count - 1;
      if (elapsed < end || last) {
        final within = elapsed - _start;
        return RunPosition(
          index: _index,
          stage: program.stageAt(_index),
          stageStart: _start,
          stageLength: length,
          stageElapsed: within > length ? length : within,
          finished: last && elapsed >= end,
        );
      }
      _start = end;
      _index++;
    }
  }
}

/// Where a run was started. Home and Focus sessions count as focus
/// statistics, carry a tag and support flip mode; toolkit runs don't.
enum RunSource { toolkit, home, focus }

/// Something running in the toolkit: a program (countdown, Pomodoro,
/// interval, scenario) or a stopwatch. All of them live in [TimerHub].
sealed class ActiveRun {
  ActiveRun({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.tracker,
    this.status = RunStatus.ready,
    this.startedAt,
    this.endedAt,
    this.endReason,
    this.historySaved = false,
    this.color = 0,
    this.source = RunSource.toolkit,
    this.tag,
    this.interruptions = 0,
  });

  final String id;
  String name;
  final DateTime createdAt;
  final ElapsedTracker tracker;
  RunStatus status;

  /// Wall-clock time of the first start.
  DateTime? startedAt;
  DateTime? endedAt;
  RunEndReason? endReason;

  /// The finished run is in history; guards against recording it twice
  /// (persisted together with the run).
  bool historySaved;

  /// Palette index the user picked to tell timers apart.
  int color;

  final RunSource source;

  /// Session label (Home / Focus).
  final String? tag;

  /// Times the phone was picked up during focus (flip mode).
  int interruptions;

  /// Home / Focus sessions: focus statistics and flip mode apply.
  bool get isSession => source != RunSource.toolkit;

  bool get isActive =>
      status == RunStatus.running ||
      status == RunStatus.paused ||
      status == RunStatus.waiting;

  Map<String, dynamic> toJson();

  Map<String, dynamic> _baseJson(String type) => {
    'type': type,
    'id': id,
    'name': name,
    'createdAt': createdAt.toUtc().toIso8601String(),
    'status': status.name,
    'tracker': tracker.toJson(),
    if (startedAt != null) 'startedAt': startedAt!.toUtc().toIso8601String(),
    if (endedAt != null) 'endedAt': endedAt!.toUtc().toIso8601String(),
    if (endReason != null) 'endReason': endReason!.name,
    'historySaved': historySaved,
    'color': color,
    if (source != RunSource.toolkit) 'source': source.name,
    if (tag != null) 'tag': tag,
    if (interruptions > 0) 'interruptions': interruptions,
  };

  /// Returns null for anything unreadable; a corrupt entry must not take
  /// the other running timers down with it.
  static ActiveRun? fromJson(Map<String, dynamic> json) {
    try {
      return switch (json['type']) {
        'program' => ProgramRun._fromJson(json),
        'stopwatch' => StopwatchRun._fromJson(json),
        _ => null,
      };
    } on Object {
      return null;
    }
  }
}

class ProgramRun extends ActiveRun {
  ProgramRun({
    required super.id,
    required super.name,
    required super.createdAt,
    required this.program,
    ElapsedTracker? tracker,
    super.status,
    super.startedAt,
    super.endedAt,
    super.endReason,
    super.historySaved,
    super.color,
    super.source,
    super.tag,
    super.interruptions,
    Map<int, int>? extraSeconds,
    this.processedIndex = 0,
    Set<int>? firedWarnings,
    this.skippedMs = 0,
    this.project,
    this.task,
  }) : extraSeconds = extraSeconds ?? {},
       firedWarnings = firedWarnings ?? {},
       super(tracker: tracker ?? ElapsedTracker()) {
    cursor = ProgramCursor(program, this.extraSeconds);
  }

  final TimerProgram program;
  final Map<int, int> extraSeconds;
  late final ProgramCursor cursor;

  /// Highest stage index whose start has been announced. Persisted, so a
  /// restore never replays transitions (sounds, history) a second time.
  int processedIndex;

  /// Warnings already given for [processedIndex] (seconds-before-end).
  final Set<int> firedWarnings;

  /// Time jumped over with "skip" / "finish stage"; not real activity.
  int skippedMs;

  String? project;
  String? task;

  RunPosition position(TimeSource time) {
    if (status == RunStatus.waiting) {
      // Held at the end of the stage that just ended, not at the start of
      // the next one (which the same elapsed time would map to).
      final length = cursor.lengthOf(processedIndex);
      return RunPosition(
        index: processedIndex,
        stage: program.stageAt(processedIndex),
        stageStart: cursor.startOf(processedIndex),
        stageLength: length,
        stageElapsed: length,
        finished: false,
      );
    }
    return cursor.locate(tracker.elapsed(time));
  }

  /// Planned length with every extension; null when it repeats forever.
  Duration? plannedLength() {
    final count = program.stageCount;
    if (count == null) return null;
    return cursor.startOf(count - 1) + cursor.lengthOf(count - 1);
  }

  /// Active time actually spent, without skipped parts.
  Duration activeTime(TimeSource time) {
    final active = tracker.elapsed(time) - Duration(milliseconds: skippedMs);
    return active.isNegative ? Duration.zero : active;
  }

  /// Seconds of [StageKind.work] (or plain timer) time actually lived
  /// through, for Pomodoro/work statistics.
  int workSeconds(TimeSource time) {
    final pos = position(time);
    var total = 0;
    for (var i = 0; i <= pos.index; i++) {
      final kind = program.stageAt(i).stage.kind;
      if (kind != StageKind.work && kind != StageKind.timer) continue;
      total += i == pos.index
          ? pos.stageElapsed.inSeconds
          : cursor.lengthOf(i).inSeconds;
    }
    return total;
  }

  /// Completed work stages so far (the Pomodoro dots).
  int completedWorkStages(TimeSource time) {
    final pos = position(time);
    var count = 0;
    for (var i = 0; i < pos.index; i++) {
      if (program.stageAt(i).stage.kind == StageKind.work) count++;
    }
    if (pos.finished && pos.stage.stage.kind == StageKind.work) count++;
    return count;
  }

  @override
  Map<String, dynamic> toJson() => {
    ..._baseJson('program'),
    'program': program.toJson(),
    if (extraSeconds.isNotEmpty)
      'extra': {for (final e in extraSeconds.entries) '${e.key}': e.value},
    'processedIndex': processedIndex,
    'firedWarnings': firedWarnings.toList(),
    'skippedMs': skippedMs,
    if (project != null) 'project': project,
    if (task != null) 'task': task,
  };

  static ProgramRun _fromJson(Map<String, dynamic> json) {
    final extra = json['extra'] as Map<String, dynamic>? ?? const {};
    return ProgramRun(
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
      createdAt: DateTime.parse(json['createdAt'] as String),
      program: TimerProgram.fromJson(json['program'] as Map<String, dynamic>),
      tracker: ElapsedTracker.fromJson(json['tracker'] as Map<String, dynamic>),
      status: RunStatus.values.byName(json['status'] as String),
      startedAt: _date(json['startedAt']),
      endedAt: _date(json['endedAt']),
      endReason: json['endReason'] == null
          ? null
          : RunEndReason.values.byName(json['endReason'] as String),
      historySaved: json['historySaved'] as bool? ?? false,
      color: json['color'] as int? ?? 0,
      source: _source(json['source']),
      tag: json['tag'] as String?,
      interruptions: json['interruptions'] as int? ?? 0,
      extraSeconds: {
        for (final e in extra.entries) int.parse(e.key): e.value as int,
      },
      processedIndex: json['processedIndex'] as int? ?? 0,
      firedWarnings: {
        for (final w in json['firedWarnings'] as List? ?? const []) w as int,
      },
      skippedMs: json['skippedMs'] as int? ?? 0,
      project: json['project'] as String?,
      task: json['task'] as String?,
    );
  }
}

class StopwatchRun extends ActiveRun {
  StopwatchRun({
    required super.id,
    required super.name,
    required super.createdAt,
    ElapsedTracker? tracker,
    super.status,
    super.startedAt,
    super.endedAt,
    super.endReason,
    super.historySaved,
    super.color,
    List<int>? laps,
  }) : laps = laps ?? [],
       super(tracker: tracker ?? ElapsedTracker());

  static const maxLaps = 999;

  /// Total elapsed milliseconds at each lap press, ascending.
  final List<int> laps;

  @override
  Map<String, dynamic> toJson() => {..._baseJson('stopwatch'), 'laps': laps};

  static StopwatchRun _fromJson(Map<String, dynamic> json) => StopwatchRun(
    id: json['id'] as String,
    name: json['name'] as String? ?? '',
    createdAt: DateTime.parse(json['createdAt'] as String),
    tracker: ElapsedTracker.fromJson(json['tracker'] as Map<String, dynamic>),
    status: RunStatus.values.byName(json['status'] as String),
    startedAt: _date(json['startedAt']),
    endedAt: _date(json['endedAt']),
    endReason: json['endReason'] == null
        ? null
        : RunEndReason.values.byName(json['endReason'] as String),
    historySaved: json['historySaved'] as bool? ?? false,
    color: json['color'] as int? ?? 0,
    laps: [for (final l in json['laps'] as List? ?? const []) l as int],
  );
}

RunSource _source(Object? value) => RunSource.values.firstWhere(
  (s) => s.name == value,
  orElse: () => RunSource.toolkit,
);

DateTime? _date(Object? value) =>
    value is String ? DateTime.tryParse(value)?.toLocal() : null;

/// Lap analysis for the stopwatch table.
class LapStats {
  LapStats(List<int> cumulativeMs)
    : durations = [
        for (var i = 0; i < cumulativeMs.length; i++)
          cumulativeMs[i] - (i == 0 ? 0 : cumulativeMs[i - 1]),
      ];

  /// Length of each lap in milliseconds.
  final List<int> durations;

  int? get best => durations.length < 2 ? null : durations.reduce(math.min);
  int? get worst => durations.length < 2 ? null : durations.reduce(math.max);
  int? get average => durations.isEmpty
      ? null
      : durations.reduce((a, b) => a + b) ~/ durations.length;

  /// Change against the previous lap; null for the first.
  int? deltaOf(int index) =>
      index == 0 ? null : durations[index] - durations[index - 1];
}
