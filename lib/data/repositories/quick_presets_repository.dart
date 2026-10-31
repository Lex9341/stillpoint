import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_constants.dart';

/// Persisted, user-editable list of quick-timer minute presets shown on the
/// Home screen. Defaults to [AppConstants.quickMinutes] until the user edits
/// it, so existing users see no change until they opt in.
class QuickPresetsRepository extends ChangeNotifier {
  QuickPresetsRepository();

  static final instance = QuickPresetsRepository();

  static const _presetsKey = 'quick_timer_presets_v1';

  SharedPreferences? _preferences;
  List<int> presets = List.of(AppConstants.quickMinutes);

  Future<void> initialize() async {
    final preferences = _preferences ??= await SharedPreferences.getInstance();
    final raw = preferences.getString(_presetsKey);
    if (raw != null) {
      try {
        presets = (jsonDecode(raw) as List).cast<int>();
      } on Object {
        presets = List.of(AppConstants.quickMinutes);
      }
    }
    notifyListeners();
  }

  /// Adds [minutes] if it's a valid, not-already-present preset. Returns
  /// `true` if it was added.
  Future<bool> addPreset(int minutes) async {
    if (minutes <= 0 || minutes > 1440 || presets.contains(minutes)) {
      return false;
    }
    presets = List.of(presets)..add(minutes);
    presets.sort();
    notifyListeners();
    await _persist();
    return true;
  }

  /// Removes [minutes], unless it's the last remaining preset (an empty
  /// preset row would break the "choose a time" flow). Returns `true` if it
  /// was removed.
  Future<bool> removePreset(int minutes) async {
    if (presets.length <= 1 || !presets.contains(minutes)) {
      return false;
    }
    presets = List.of(presets)..remove(minutes);
    notifyListeners();
    await _persist();
    return true;
  }

  Future<void> _persist() async {
    await _requirePreferences().setString(_presetsKey, jsonEncode(presets));
  }

  SharedPreferences _requirePreferences() {
    final preferences = _preferences;
    if (preferences == null) {
      throw StateError(
        'QuickPresetsRepository.initialize must be called first.',
      );
    }
    return preferences;
  }
}
