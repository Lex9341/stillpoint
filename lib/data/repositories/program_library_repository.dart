import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/time/timer_program.dart';

/// The user's saved programs (interval workouts, scenarios, named
/// countdowns, Pomodoro variants) plus favorites, which may also point at
/// built-in templates. Running timers keep their own copy of the program,
/// so editing or deleting one here never disturbs a timer in progress.
class ProgramLibraryRepository extends ChangeNotifier {
  ProgramLibraryRepository();

  static final instance = ProgramLibraryRepository();
  static const storageKey = 'timer_programs_v1';
  static const maxPrograms = 200;

  final List<TimerProgram> _programs = [];
  final Map<String, (DateTime created, DateTime updated)> _meta = {};
  final Set<String> _favorites = {};
  int skippedOnLoad = 0;

  List<TimerProgram> get programs => List.unmodifiable(_programs);
  Set<String> get favorites => Set.unmodifiable(_favorites);
  bool isFavorite(String id) => _favorites.contains(id);
  DateTime? updatedAt(String id) => _meta[id]?.$2;

  TimerProgram? byId(String id) {
    for (final program in _programs) {
      if (program.id == id) return program;
    }
    return null;
  }

  Future<void> initialize() async {
    try {
      final preferences = await SharedPreferences.getInstance();
      final raw = preferences.getString(storageKey);
      if (raw == null) return;
      final json = jsonDecode(raw) as Map<String, dynamic>;
      _programs.clear();
      for (final entry in json['programs'] as List? ?? const []) {
        try {
          final map = entry as Map<String, dynamic>;
          final program = TimerProgram.fromJson(map);
          _programs.add(program);
          final created = DateTime.tryParse(map['createdAt'] as String? ?? '');
          final updated = DateTime.tryParse(map['updatedAt'] as String? ?? '');
          _meta[program.id] = (
            created ?? DateTime.now(),
            updated ?? created ?? DateTime.now(),
          );
        } on Object {
          skippedOnLoad++;
        }
      }
      _favorites
        ..clear()
        ..addAll([
          for (final id in json['favorites'] as List? ?? const [])
            if (id is String) id,
        ]);
    } on Object {
      // Unreadable library: start empty, don't crash.
    }
    notifyListeners();
  }

  String newId() =>
      'u${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}';

  /// Inserts or replaces by id.
  Future<void> save(TimerProgram program) async {
    final now = DateTime.now();
    final index = _programs.indexWhere((p) => p.id == program.id);
    if (index >= 0) {
      _programs[index] = program;
      _meta[program.id] = (_meta[program.id]?.$1 ?? now, now);
    } else {
      if (_programs.length >= maxPrograms) {
        throw StateError('library full');
      }
      _programs.add(program);
      _meta[program.id] = (now, now);
    }
    await _changed();
  }

  Future<TimerProgram> duplicate(TimerProgram program, String name) async {
    final copy = program.copyWith(id: newId(), name: name);
    await save(copy);
    return copy;
  }

  Future<void> delete(String id) async {
    _programs.removeWhere((p) => p.id == id);
    _meta.remove(id);
    _favorites.remove(id);
    await _changed();
  }

  Future<void> toggleFavorite(String id) async {
    if (!_favorites.remove(id)) _favorites.add(id);
    await _changed();
  }

  Future<void> reorder(int oldIndex, int newIndex) async {
    if (oldIndex < 0 || oldIndex >= _programs.length) return;
    final program = _programs.removeAt(oldIndex);
    _programs.insert(newIndex.clamp(0, _programs.length), program);
    await _changed();
  }

  /// Adds imported programs. One with an id already in the library is a
  /// duplicate and skipped when identical, otherwise added under a new id.
  /// Returns (added, skipped).
  Future<(int, int)> importPrograms(List<TimerProgram> incoming) async {
    var added = 0;
    var skipped = 0;
    for (final program in incoming) {
      final existing = byId(program.id);
      if (existing != null &&
          jsonEncode(existing.toJson()) == jsonEncode(program.toJson())) {
        skipped++;
        continue;
      }
      if (_programs.length >= maxPrograms) {
        skipped++;
        continue;
      }
      final toAdd = existing == null || program.id.startsWith('builtin:')
          ? program.copyWith(
              id: program.id.startsWith('builtin:') ? newId() : program.id,
            )
          : program.copyWith(id: newId());
      _programs.add(toAdd);
      final now = DateTime.now();
      _meta[toAdd.id] = (now, now);
      added++;
      // Distinct ids for programs imported in the same microsecond.
      await Future<void>.delayed(const Duration(microseconds: 1));
    }
    if (added > 0) await _changed();
    return (added, skipped);
  }

  Future<void> clear() async {
    _programs.clear();
    _meta.clear();
    _favorites.clear();
    await _changed();
  }

  Future<void> _changed() async {
    notifyListeners();
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(
      storageKey,
      jsonEncode({
        'version': 1,
        'programs': [
          for (final p in _programs)
            {
              ...p.toJson(),
              'createdAt': _meta[p.id]?.$1.toIso8601String(),
              'updatedAt': _meta[p.id]?.$2.toIso8601String(),
            },
        ],
        'favorites': _favorites.toList(),
      }),
    );
  }

  @visibleForTesting
  void resetForTest() {
    _programs.clear();
    _meta.clear();
    _favorites.clear();
    skippedOnLoad = 0;
  }
}
