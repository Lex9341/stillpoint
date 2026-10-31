class FocusSession {
  const FocusSession({
    required this.id,
    required this.createdAt,
    required this.endedAt,
    required this.focusSeconds,
    required this.breakSeconds,
    required this.cyclesPlanned,
    required this.cyclesCompleted,
    required this.totalFocusCompletedSeconds,
    required this.isFinished,
    this.tag,
    this.interruptions = 0,
  });

  final String id;
  final DateTime createdAt;
  final DateTime endedAt;
  final int focusSeconds;
  final int breakSeconds;
  final int cyclesPlanned;
  final int cyclesCompleted;
  final int totalFocusCompletedSeconds;
  final bool isFinished;

  /// Optional user label ("Work", "Study", ...) chosen before starting.
  final String? tag;

  /// Times the phone was picked up during a focus phase in flip mode.
  final int interruptions;

  Map<String, dynamic> toJson() => {
    'id': id,
    'createdAt': createdAt.toIso8601String(),
    'endedAt': endedAt.toIso8601String(),
    'focusSeconds': focusSeconds,
    'breakSeconds': breakSeconds,
    'cyclesPlanned': cyclesPlanned,
    'cyclesCompleted': cyclesCompleted,
    'totalFocusCompletedSeconds': totalFocusCompletedSeconds,
    'isFinished': isFinished,
    if (tag != null) 'tag': tag,
    if (interruptions > 0) 'interruptions': interruptions,
  };

  factory FocusSession.fromJson(Map<String, dynamic> json) => FocusSession(
    id: json['id'] as String,
    createdAt: DateTime.parse(json['createdAt'] as String),
    endedAt: DateTime.parse(json['endedAt'] as String),
    focusSeconds: json['focusSeconds'] as int,
    breakSeconds: json['breakSeconds'] as int,
    cyclesPlanned: json['cyclesPlanned'] as int,
    cyclesCompleted: json['cyclesCompleted'] as int,
    totalFocusCompletedSeconds: json['totalFocusCompletedSeconds'] as int,
    isFinished: json['isFinished'] as bool,
    tag: json['tag'] as String?,
    interruptions: json['interruptions'] as int? ?? 0,
  );

  FocusSession copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? endedAt,
    int? focusSeconds,
    int? breakSeconds,
    int? cyclesPlanned,
    int? cyclesCompleted,
    int? totalFocusCompletedSeconds,
    bool? isFinished,
    String? tag,
    int? interruptions,
  }) => FocusSession(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    endedAt: endedAt ?? this.endedAt,
    focusSeconds: focusSeconds ?? this.focusSeconds,
    breakSeconds: breakSeconds ?? this.breakSeconds,
    cyclesPlanned: cyclesPlanned ?? this.cyclesPlanned,
    cyclesCompleted: cyclesCompleted ?? this.cyclesCompleted,
    totalFocusCompletedSeconds:
        totalFocusCompletedSeconds ?? this.totalFocusCompletedSeconds,
    isFinished: isFinished ?? this.isFinished,
    tag: tag ?? this.tag,
    interruptions: interruptions ?? this.interruptions,
  );
}
