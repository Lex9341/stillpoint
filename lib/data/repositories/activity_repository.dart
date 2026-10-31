import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/utils/serial_queue.dart';
import '../models/activity_record.dart';

/// History of toolkit runs (countdowns, stopwatches, Pomodoro, intervals,
/// scenarios), newest first. Loaded once into memory, every change written
/// through. Upserts by id, so recording the same run twice (an extended
/// timer, a retried write) updates it instead of duplicating it.
class ActivityRepository extends ChangeNotifier {
  ActivityRepository();

  static final instance = ActivityRepository();

  static const storageKey = 'activity_log_v1';

  /// Oldest entries beyond this are dropped so storage can't grow forever.
  static const maxRecords = 5000;

  final _writes = SerialQueue();
  List<ActivityRecord> _records = [];
  bool _loaded = false;

  /// Entries that couldn't be read on load (kept out of the list, reported
  /// so the user isn't silently missing data).
  int skippedOnLoad = 0;

  List<ActivityRecord> get records => List.unmodifiable(_records);

  Future<void> initialize() async {
    if (_loaded) return;
    _loaded = true;
    try {
      final preferences = await SharedPreferences.getInstance();
      final raw = preferences.getString(storageKey);
      if (raw == null) return;
      final decoded = jsonDecode(raw);
      if (decoded is! List) return;
      for (final entry in decoded) {
        try {
          _records.add(ActivityRecord.fromJson(entry as Map<String, dynamic>));
        } on Object {
          skippedOnLoad++;
        }
      }
      _sort();
    } on Object {
      // Unreadable history: start empty rather than crash; nothing is
      // written back until the user records something new.
    }
    notifyListeners();
  }

  ActivityRecord? byId(String id) {
    for (final record in _records) {
      if (record.id == id) return record;
    }
    return null;
  }

  Future<void> save(ActivityRecord record) async {
    _records.removeWhere((r) => r.id == record.id);
    _records.add(record);
    _sort();
    if (_records.length > maxRecords) {
      _records = _records.sublist(0, maxRecords);
    }
    notifyListeners();
    await _flush();
  }

  /// Adds records that aren't already present (by id). Returns how many
  /// were new.
  Future<int> addAll(Iterable<ActivityRecord> records) async {
    final known = _records.map((r) => r.id).toSet();
    var added = 0;
    for (final record in records) {
      if (known.add(record.id)) {
        _records.add(record);
        added++;
      }
    }
    if (added == 0) return 0;
    _sort();
    notifyListeners();
    await _flush();
    return added;
  }

  Future<void> delete(String id) async {
    _records.removeWhere((r) => r.id == id);
    notifyListeners();
    await _flush();
  }

  Future<void> clear() async {
    _records = [];
    notifyListeners();
    await _flush();
  }

  void _sort() => _records.sort((a, b) => b.startedAt.compareTo(a.startedAt));

  /// Writes the whole list. Throws on failure so the caller (and through
  /// it the engine) knows the record isn't durable and can retry.
  Future<void> _flush() => _writes.run(() async {
    final preferences = await SharedPreferences.getInstance();
    final ok = await preferences.setString(
      storageKey,
      jsonEncode([for (final r in _records) r.toJson()]),
    );
    if (!ok) throw StateError('activity history write failed');
  });

  @visibleForTesting
  void resetForTest() {
    _records = [];
    _loaded = false;
    skippedOnLoad = 0;
  }
}
