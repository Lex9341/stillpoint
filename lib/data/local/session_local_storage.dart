import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../core/utils/serial_queue.dart';

class SessionLocalStorage {
  static const timerKey = 'timer_sessions_v1';
  static const focusKey = 'focus_sessions_v1';
  static const checkpointKey = 'running_checkpoint_v1';
  static const deletedIdsKey = 'deleted_session_ids_v1';

  /// Serializes every mutation. An unsynchronized read-modify-write cycle
  /// above SharedPreferences can interleave (e.g. a session save racing a
  /// sync-pull save), where both callers read the old list and the second
  /// silently overwrites the first's write.
  final _mutations = SerialQueue();

  Future<List<Map<String, dynamic>>> read(String key) async {
    final SharedPreferences preferences;
    try {
      preferences = await SharedPreferences.getInstance();
    } on Object {
      return const [];
    }

    final List<String> values;
    try {
      values = preferences.getStringList(key) ?? const [];
    } on Object {
      return const [];
    }

    final entries = <Map<String, dynamic>>[];
    for (final value in values) {
      try {
        final decoded = jsonDecode(value);
        if (decoded is Map<String, dynamic>) entries.add(decoded);
      } on Object {
        // Ignore corrupted entries and keep loading the rest of history.
      }
    }
    return entries;
  }

  /// Upsert by `value['id']`: replaces any existing entry with the same id
  /// instead of always prepending a new one. Nothing today calls this twice
  /// for the same id (every session id is derived from a fresh start
  /// timestamp, and each save screen guards against saving itself twice),
  /// but without this a future caller that legitimately re-saves an
  /// existing id - an import/export round-trip, say - would silently
  /// duplicate that session in history instead of updating it.
  Future<void> append(String key, Map<String, dynamic> value) =>
      _mutations.run(() async {
        final preferences = await SharedPreferences.getInstance();
        final values = preferences.getStringList(key) ?? <String>[];
        final id = value['id'];
        final withoutExisting = id == null
            ? values
            : values.where((existing) {
                try {
                  final decoded = jsonDecode(existing);
                  return !(decoded is Map<String, dynamic> &&
                      decoded['id'] == id);
                } on Object {
                  return true;
                }
              }).toList();
        await preferences.setStringList(key, [
          jsonEncode(value),
          ...withoutExisting,
        ]);
      });

  Future<void> remove(String key, String id) => _mutations.run(() async {
    final preferences = await SharedPreferences.getInstance();
    final values = preferences.getStringList(key) ?? <String>[];
    final filtered = values.where((value) {
      try {
        final decoded = jsonDecode(value);
        return !(decoded is Map<String, dynamic> && decoded['id'] == id);
      } on Object {
        return true;
      }
    }).toList();
    await preferences.setStringList(key, filtered);
  });

  Future<void> clear(String key) => _mutations.run(() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove(key);
  });

  Future<void> writeObject(String key, Map<String, dynamic> value) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(key, jsonEncode(value));
  }

  Future<Map<String, dynamic>?> readObject(String key) async {
    final SharedPreferences preferences;
    try {
      preferences = await SharedPreferences.getInstance();
    } on Object {
      return null;
    }
    final raw = preferences.getString(key);
    if (raw == null) return null;
    try {
      final decoded = jsonDecode(raw);
      return decoded is Map<String, dynamic> ? decoded : null;
    } on Object {
      return null;
    }
  }

  Future<void> removeObject(String key) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove(key);
  }

  /// Persisted tombstones for session ids whose local delete hasn't reached
  /// the server yet, so a later pull doesn't resurrect them.
  Future<List<String>> readDeletedIds() async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.getStringList(deletedIdsKey) ?? const [];
  }

  Future<void> addDeletedId(String id) => _mutations.run(() async {
    final preferences = await SharedPreferences.getInstance();
    final ids = preferences.getStringList(deletedIdsKey) ?? <String>[];
    if (!ids.contains(id)) {
      await preferences.setStringList(deletedIdsKey, [...ids, id]);
    }
  });

  Future<void> removeDeletedId(String id) => _mutations.run(() async {
    final preferences = await SharedPreferences.getInstance();
    final ids = preferences.getStringList(deletedIdsKey) ?? <String>[];
    final filtered = ids.where((value) => value != id).toList();
    await preferences.setStringList(deletedIdsKey, filtered);
  });
}
