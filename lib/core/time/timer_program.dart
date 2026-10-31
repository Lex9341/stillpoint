/// What a toolkit timer runs: an ordered list of stages, optionally grouped
/// into repeated blocks, the whole program optionally repeated. A plain
/// countdown is a one-stage program; Pomodoro, interval workouts and
/// user scenarios are longer programs. They all run on the same engine
/// ([ProgramCursor] + [ProgramRun]), none has its own countdown logic.
library;

enum TimerMode { countdown, pomodoro, interval, scenario }

/// Drives the stage's label, color and sound cue.
enum StageKind { timer, prepare, work, rest, longRest, cooldown }

enum ProgramCategory {
  work,
  study,
  sport,
  cooking,
  rest,
  sleep,
  meditation,
  games,
  home,
  other,
}

/// Limits enforced on everything a program can contain, so an imported or
/// hand-edited file can never make the engine loop or allocate without bound.
abstract final class ProgramLimits {
  static const maxStageSeconds = 24 * 3600;
  static const maxStagesPerBlock = 50;
  static const maxBlocks = 20;
  static const maxRepeats = 999;
  static const maxNameLength = 60;
  static const maxDescriptionLength = 300;
  static const maxWarnings = 5;
}

class TimerStage {
  const TimerStage({
    required this.name,
    required this.kind,
    required this.seconds,
  });

  final String name;
  final StageKind kind;
  final int seconds;

  TimerStage copyWith({String? name, StageKind? kind, int? seconds}) =>
      TimerStage(
        name: name ?? this.name,
        kind: kind ?? this.kind,
        seconds: seconds ?? this.seconds,
      );

  Map<String, dynamic> toJson() => {
    'name': name,
    'kind': kind.name,
    'seconds': seconds,
  };

  /// Throws [FormatException] on anything out of range; see [ProgramLimits].
  factory TimerStage.fromJson(Map<String, dynamic> json) {
    final seconds = json['seconds'];
    if (seconds is! int ||
        seconds < 1 ||
        seconds > ProgramLimits.maxStageSeconds) {
      throw const FormatException('stage.seconds');
    }
    return TimerStage(
      name: _cleanName(json['name']),
      kind: _enumByName(StageKind.values, json['kind'], StageKind.timer),
      seconds: seconds,
    );
  }
}

class StageBlock {
  const StageBlock({required this.stages, this.repeat = 1, this.name = ''});

  final String name;
  final List<TimerStage> stages;
  final int repeat;

  int get cycleSeconds => stages.fold(0, (sum, s) => sum + s.seconds);

  StageBlock copyWith({String? name, List<TimerStage>? stages, int? repeat}) =>
      StageBlock(
        name: name ?? this.name,
        stages: stages ?? this.stages,
        repeat: repeat ?? this.repeat,
      );

  Map<String, dynamic> toJson() => {
    if (name.isNotEmpty) 'name': name,
    'repeat': repeat,
    'stages': stages.map((s) => s.toJson()).toList(),
  };

  factory StageBlock.fromJson(Map<String, dynamic> json) {
    final stages = json['stages'];
    if (stages is! List ||
        stages.isEmpty ||
        stages.length > ProgramLimits.maxStagesPerBlock) {
      throw const FormatException('block.stages');
    }
    final repeat = json['repeat'] ?? 1;
    if (repeat is! int || repeat < 1 || repeat > ProgramLimits.maxRepeats) {
      throw const FormatException('block.repeat');
    }
    return StageBlock(
      name: _cleanName(json['name']),
      repeat: repeat,
      stages: [
        for (final s in stages)
          if (s is Map<String, dynamic>)
            TimerStage.fromJson(s)
          else
            throw const FormatException('stage'),
      ],
    );
  }
}

/// One stage as it will actually run, with its position for display.
class FlatStage {
  const FlatStage({
    required this.stage,
    required this.blockIndex,
    required this.round,
    required this.roundsInBlock,
    required this.cycle,
  });

  final TimerStage stage;
  final int blockIndex;

  /// 1-based repetition of the block this stage belongs to.
  final int round;
  final int roundsInBlock;

  /// 1-based repetition of the whole program.
  final int cycle;
}

class TimerProgram {
  const TimerProgram({
    required this.id,
    required this.name,
    required this.mode,
    required this.blocks,
    this.category = ProgramCategory.other,
    this.description = '',
    this.icon = 'timer',
    this.repeat = 1,
    this.autoAdvance = true,
    this.warnings = const [],
  });

  final String id;
  final String name;
  final TimerMode mode;
  final ProgramCategory category;
  final String description;

  /// A key of [programIcons] (UI side); unknown keys fall back to a timer.
  final String icon;
  final List<StageBlock> blocks;

  /// Whole-program repetitions; 0 repeats until the user stops it.
  final int repeat;

  /// Start the next stage on its own; when false the run waits at each
  /// stage boundary until the user taps "Next".
  final bool autoAdvance;

  /// Seconds-before-stage-end at which a warning cue plays (e.g. 60, 10).
  final List<int> warnings;

  bool get repeatsForever => repeat == 0;

  /// One pass through every block.
  List<FlatStage> flattenCycle(int cycle) => [
    for (var b = 0; b < blocks.length; b++)
      for (var r = 1; r <= blocks[b].repeat; r++)
        for (final stage in blocks[b].stages)
          FlatStage(
            stage: stage,
            blockIndex: b,
            round: r,
            roundsInBlock: blocks[b].repeat,
            cycle: cycle,
          ),
  ];

  int get stagesPerCycle =>
      blocks.fold(0, (sum, b) => sum + b.stages.length * b.repeat);

  int get cycleSeconds =>
      blocks.fold(0, (sum, b) => sum + b.cycleSeconds * b.repeat);

  /// Total planned length; null when it repeats forever.
  int? get totalSeconds => repeatsForever ? null : cycleSeconds * repeat;

  /// Stage [index] of the whole run, cycles included.
  FlatStage stageAt(int index) {
    final perCycle = stagesPerCycle;
    final cycle = index ~/ perCycle;
    var within = index % perCycle;
    for (var b = 0; b < blocks.length; b++) {
      final block = blocks[b];
      final size = block.stages.length * block.repeat;
      if (within < size) {
        return FlatStage(
          stage: block.stages[within % block.stages.length],
          blockIndex: b,
          round: within ~/ block.stages.length + 1,
          roundsInBlock: block.repeat,
          cycle: cycle + 1,
        );
      }
      within -= size;
    }
    throw StateError('unreachable');
  }

  /// Number of stages the run has in total; null when it never ends.
  int? get stageCount => repeatsForever ? null : stagesPerCycle * repeat;

  TimerProgram copyWith({
    String? id,
    String? name,
    TimerMode? mode,
    ProgramCategory? category,
    String? description,
    String? icon,
    List<StageBlock>? blocks,
    int? repeat,
    bool? autoAdvance,
    List<int>? warnings,
  }) => TimerProgram(
    id: id ?? this.id,
    name: name ?? this.name,
    mode: mode ?? this.mode,
    category: category ?? this.category,
    description: description ?? this.description,
    icon: icon ?? this.icon,
    blocks: blocks ?? this.blocks,
    repeat: repeat ?? this.repeat,
    autoAdvance: autoAdvance ?? this.autoAdvance,
    warnings: warnings ?? this.warnings,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'mode': mode.name,
    'category': category.name,
    if (description.isNotEmpty) 'description': description,
    'icon': icon,
    'repeat': repeat,
    'autoAdvance': autoAdvance,
    'warnings': warnings,
    'blocks': blocks.map((b) => b.toJson()).toList(),
  };

  /// Strict parser shared by storage and import: every value is type- and
  /// range-checked, unknown fields are ignored, and nothing in a program can
  /// express anything but durations and labels.
  factory TimerProgram.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    if (id is! String || id.isEmpty || id.length > 64) {
      throw const FormatException('program.id');
    }
    final blocks = json['blocks'];
    if (blocks is! List ||
        blocks.isEmpty ||
        blocks.length > ProgramLimits.maxBlocks) {
      throw const FormatException('program.blocks');
    }
    final repeat = json['repeat'] ?? 1;
    if (repeat is! int || repeat < 0 || repeat > ProgramLimits.maxRepeats) {
      throw const FormatException('program.repeat');
    }
    final warnings = json['warnings'] ?? const [];
    if (warnings is! List || warnings.length > ProgramLimits.maxWarnings) {
      throw const FormatException('program.warnings');
    }
    final description = json['description'] ?? '';
    return TimerProgram(
      id: id,
      name: _cleanName(json['name']),
      mode: _enumByName(TimerMode.values, json['mode'], TimerMode.scenario),
      category: _enumByName(
        ProgramCategory.values,
        json['category'],
        ProgramCategory.other,
      ),
      description: description is String
          ? description.substring(
              0,
              description.length.clamp(0, ProgramLimits.maxDescriptionLength),
            )
          : '',
      icon: json['icon'] is String ? json['icon'] as String : 'timer',
      repeat: repeat,
      autoAdvance: json['autoAdvance'] is bool
          ? json['autoAdvance'] as bool
          : true,
      warnings: [
        for (final w in warnings)
          if (w is int && w > 0 && w <= 3600) w,
      ]..sort((a, b) => b.compareTo(a)),
      blocks: [
        for (final b in blocks)
          if (b is Map<String, dynamic>)
            StageBlock.fromJson(b)
          else
            throw const FormatException('block'),
      ],
    );
  }

  // ---- builders for the modes that aren't free-form

  static TimerProgram countdown({
    required String id,
    required String name,
    required int seconds,
    ProgramCategory category = ProgramCategory.other,
    int repeat = 1,
    List<int> warnings = const [],
    String icon = 'timer',
  }) => TimerProgram(
    id: id,
    name: name,
    mode: TimerMode.countdown,
    category: category,
    icon: icon,
    repeat: repeat,
    warnings: warnings,
    blocks: [
      StageBlock(
        stages: [TimerStage(name: '', kind: StageKind.timer, seconds: seconds)],
      ),
    ],
  );

  /// Classic Pomodoro: [sessionsBeforeLong] work sessions separated by short
  /// breaks, then a long break; [cycles] of those (0 = until stopped).
  static TimerProgram pomodoro({
    required String id,
    required String name,
    int workSeconds = 25 * 60,
    int shortBreakSeconds = 5 * 60,
    int longBreakSeconds = 15 * 60,
    int sessionsBeforeLong = 4,
    int cycles = 1,
    bool autoAdvance = true,
    List<int> warnings = const [],
    ProgramCategory category = ProgramCategory.work,
  }) {
    final stages = <TimerStage>[];
    for (var i = 0; i < sessionsBeforeLong; i++) {
      stages.add(
        TimerStage(name: '', kind: StageKind.work, seconds: workSeconds),
      );
      final last = i == sessionsBeforeLong - 1;
      if (last && longBreakSeconds > 0) {
        stages.add(
          TimerStage(
            name: '',
            kind: StageKind.longRest,
            seconds: longBreakSeconds,
          ),
        );
      } else if (!last && shortBreakSeconds > 0) {
        stages.add(
          TimerStage(
            name: '',
            kind: StageKind.rest,
            seconds: shortBreakSeconds,
          ),
        );
      }
    }
    return TimerProgram(
      id: id,
      name: name,
      mode: TimerMode.pomodoro,
      category: category,
      icon: 'pomodoro',
      repeat: cycles,
      autoAdvance: autoAdvance,
      warnings: warnings,
      blocks: [StageBlock(stages: stages)],
    );
  }
}

String _cleanName(Object? value) {
  if (value is! String) return '';
  final trimmed = value.trim();
  return trimmed.length > ProgramLimits.maxNameLength
      ? trimmed.substring(0, ProgramLimits.maxNameLength)
      : trimmed;
}

T _enumByName<T extends Enum>(List<T> values, Object? name, T fallback) {
  for (final value in values) {
    if (value.name == name) return value;
  }
  return fallback;
}
