import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Moments that can make a sound or vibrate, each switchable on its own.
enum ToolkitEvent { start, warning, lastSeconds, finish, workStart, restStart }

enum SoundPack { signal, minimal, digital, soft, sport }

enum RingStyle { thin, thick, double, minimal, glow }

enum ToolkitMode { countdown, stopwatch, pomodoro, interval, multi }

class QuickPreset {
  const QuickPreset(this.seconds, [this.label = '']);

  final int seconds;
  final String label;

  Map<String, dynamic> toJson() => {
    's': seconds,
    if (label.isNotEmpty) 'l': label,
  };

  static QuickPreset? fromJson(Object? json) {
    if (json is! Map) return null;
    final s = json['s'];
    if (s is! int || s < 1 || s > 24 * 3600) return null;
    final l = json['l'];
    return QuickPreset(s, l is String ? l : '');
  }
}

/// Usage of one preset or program, for the "suggested" row.
class UsageEntry {
  const UsageEntry(this.count, this.lastUsed);

  final int count;
  final DateTime lastUsed;
}

/// Every setting of the timer toolkit, persisted as one versioned JSON
/// document (see [_version]) so it can be exported, imported and reset as a
/// unit. Unknown or invalid values fall back to defaults field by field.
class ToolkitSettings {
  ToolkitSettings({
    this.lastMode = ToolkitMode.countdown,
    this.countdownSeconds = 10 * 60,
    this.countdownRepeat = 1,
    List<int>? warnings,
    List<QuickPreset>? quickPresets,
    this.pomodoroWork = 25 * 60,
    this.pomodoroShort = 5 * 60,
    this.pomodoroLong = 15 * 60,
    this.pomodoroBeforeLong = 4,
    this.pomodoroCycles = 1,
    this.pomodoroAutoAdvance = true,
    this.pomodoroProject = '',
    this.soundPack = SoundPack.signal,
    this.volume = 1,
    Map<ToolkitEvent, bool>? sounds,
    Map<ToolkitEvent, bool>? vibrations,
    this.ringStyle = RingStyle.thick,
    this.ringThickness = 12,
    this.digitScale = 1,
    this.showHundredths = true,
    this.reduceMotion = false,
    this.smartSuggestions = true,
    Map<String, UsageEntry>? usage,
  }) : warnings = warnings ?? const [10],
       quickPresets = quickPresets ?? defaultPresets,
       sounds = sounds ?? {for (final e in ToolkitEvent.values) e: true},
       vibrations =
           vibrations ?? {for (final e in ToolkitEvent.values) e: true},
       usage = usage ?? {};

  static const _version = 1;

  static const defaultPresets = [
    QuickPreset(10),
    QuickPreset(30),
    QuickPreset(60),
    QuickPreset(3 * 60),
    QuickPreset(5 * 60),
    QuickPreset(10 * 60),
    QuickPreset(15 * 60),
    QuickPreset(20 * 60),
    QuickPreset(25 * 60),
    QuickPreset(30 * 60),
    QuickPreset(45 * 60),
    QuickPreset(60 * 60),
    QuickPreset(90 * 60),
    QuickPreset(120 * 60),
  ];

  static const maxPresets = 30;

  ToolkitMode lastMode;
  int countdownSeconds;

  /// 1 = once, N = N times, 0 = until stopped.
  int countdownRepeat;

  /// Seconds-before-end warnings applied to countdowns and Pomodoro.
  List<int> warnings;
  List<QuickPreset> quickPresets;
  int pomodoroWork;
  int pomodoroShort;
  int pomodoroLong;
  int pomodoroBeforeLong;
  int pomodoroCycles;
  bool pomodoroAutoAdvance;
  String pomodoroProject;
  SoundPack soundPack;
  double volume;
  Map<ToolkitEvent, bool> sounds;
  Map<ToolkitEvent, bool> vibrations;
  RingStyle ringStyle;
  double ringThickness;
  double digitScale;
  bool showHundredths;
  bool reduceMotion;
  bool smartSuggestions;
  Map<String, UsageEntry> usage;

  Map<String, dynamic> toJson() => {
    'version': _version,
    'lastMode': lastMode.name,
    'countdownSeconds': countdownSeconds,
    'countdownRepeat': countdownRepeat,
    'warnings': warnings,
    'quickPresets': quickPresets.map((p) => p.toJson()).toList(),
    'pomodoro': {
      'work': pomodoroWork,
      'short': pomodoroShort,
      'long': pomodoroLong,
      'beforeLong': pomodoroBeforeLong,
      'cycles': pomodoroCycles,
      'autoAdvance': pomodoroAutoAdvance,
      'project': pomodoroProject,
    },
    'soundPack': soundPack.name,
    'volume': volume,
    'sounds': {for (final e in sounds.entries) e.key.name: e.value},
    'vibrations': {for (final e in vibrations.entries) e.key.name: e.value},
    'ringStyle': ringStyle.name,
    'ringThickness': ringThickness,
    'digitScale': digitScale,
    'showHundredths': showHundredths,
    'reduceMotion': reduceMotion,
    'smartSuggestions': smartSuggestions,
    'usage': {
      for (final e in usage.entries)
        e.key: [e.value.count, e.value.lastUsed.millisecondsSinceEpoch],
    },
  };

  factory ToolkitSettings.fromJson(Map<String, dynamic> json) {
    final d = ToolkitSettings();
    T pick<T>(Object? value, T fallback, [bool Function(T)? valid]) =>
        value is T && (valid == null || valid(value)) ? value : fallback;
    E pickEnum<E extends Enum>(List<E> values, Object? name, E fallback) =>
        values.firstWhere((v) => v.name == name, orElse: () => fallback);
    int seconds(Object? value, int fallback, {int min = 1}) =>
        pick<int>(value, fallback, (v) => v >= min && v <= 24 * 3600);
    Map<ToolkitEvent, bool> flags(Object? value) => {
      for (final e in ToolkitEvent.values)
        e: value is Map && value[e.name] is bool ? value[e.name] as bool : true,
    };
    double number(Object? value, double fallback, double min, double max) {
      if (value is! num) return fallback;
      return value.toDouble().clamp(min, max);
    }

    final pomodoro = json['pomodoro'] is Map ? json['pomodoro'] as Map : {};
    final presets = [
      for (final p in json['quickPresets'] as List? ?? const [])
        ?QuickPreset.fromJson(p),
    ];
    final usage = <String, UsageEntry>{};
    final rawUsage = json['usage'];
    if (rawUsage is Map) {
      for (final e in rawUsage.entries) {
        final v = e.value;
        if (e.key is String && v is List && v.length == 2) {
          final count = v[0];
          final last = v[1];
          if (count is int && last is int) {
            usage[e.key as String] = UsageEntry(
              count,
              DateTime.fromMillisecondsSinceEpoch(last),
            );
          }
        }
      }
    }
    return ToolkitSettings(
      lastMode: pickEnum(ToolkitMode.values, json['lastMode'], d.lastMode),
      countdownSeconds: seconds(json['countdownSeconds'], d.countdownSeconds),
      countdownRepeat: pick<int>(
        json['countdownRepeat'],
        1,
        (v) => v >= 0 && v <= 999,
      ),
      warnings: [
        for (final w in json['warnings'] as List? ?? d.warnings)
          if (w is int && w > 0 && w <= 3600) w,
      ].take(5).toList(),
      quickPresets: presets.isEmpty
          ? d.quickPresets
          : presets.take(maxPresets).toList(),
      pomodoroWork: seconds(pomodoro['work'], d.pomodoroWork, min: 60),
      pomodoroShort: seconds(pomodoro['short'], d.pomodoroShort, min: 0),
      pomodoroLong: seconds(pomodoro['long'], d.pomodoroLong, min: 0),
      pomodoroBeforeLong: pick<int>(
        pomodoro['beforeLong'],
        d.pomodoroBeforeLong,
        (v) => v >= 1 && v <= 12,
      ),
      pomodoroCycles: pick<int>(
        pomodoro['cycles'],
        d.pomodoroCycles,
        (v) => v >= 0 && v <= 20,
      ),
      pomodoroAutoAdvance: pick<bool>(pomodoro['autoAdvance'], true),
      pomodoroProject: pick<String>(
        pomodoro['project'],
        '',
        (v) => v.length <= 60,
      ),
      soundPack: pickEnum(SoundPack.values, json['soundPack'], d.soundPack),
      volume: number(json['volume'], 1, 0, 1),
      sounds: flags(json['sounds']),
      vibrations: flags(json['vibrations']),
      ringStyle: pickEnum(RingStyle.values, json['ringStyle'], d.ringStyle),
      ringThickness: number(json['ringThickness'], 12, 2, 28),
      digitScale: number(json['digitScale'], 1, 0.7, 1.4),
      showHundredths: pick<bool>(json['showHundredths'], true),
      reduceMotion: pick<bool>(json['reduceMotion'], false),
      smartSuggestions: pick<bool>(json['smartSuggestions'], true),
      usage: usage,
    );
  }
}

class ToolkitSettingsRepository extends ChangeNotifier {
  ToolkitSettingsRepository();

  static final instance = ToolkitSettingsRepository();
  static const storageKey = 'toolkit_settings_v1';

  ToolkitSettings settings = ToolkitSettings();
  SharedPreferences? _preferences;

  Future<void> initialize() async {
    try {
      final preferences = _preferences ??=
          await SharedPreferences.getInstance();
      final raw = preferences.getString(storageKey);
      if (raw != null) {
        final decoded = jsonDecode(raw);
        if (decoded is Map<String, dynamic>) {
          settings = ToolkitSettings.fromJson(decoded);
        }
      }
    } on Object {
      // Corrupted settings: defaults. They're rewritten on the next change.
      settings = ToolkitSettings();
    }
    notifyListeners();
  }

  /// Applies [change] and persists. Listeners update immediately; the
  /// write follows.
  Future<void> update(void Function(ToolkitSettings s) change) async {
    change(settings);
    notifyListeners();
    await _write();
  }

  Future<void> replace(ToolkitSettings value) async {
    settings = value;
    notifyListeners();
    await _write();
  }

  Future<void> resetToDefaults() => replace(ToolkitSettings());

  Future<void> _write() async {
    try {
      final preferences = _preferences ??=
          await SharedPreferences.getInstance();
      await preferences.setString(storageKey, jsonEncode(settings.toJson()));
    } on Object {
      // Keep the in-memory value; it is retried with the next change.
    }
  }

  /// Counts one use of a preset/program for the suggestions row; does
  /// nothing when the user turned suggestions off.
  Future<void> recordUse(String key, DateTime at) async {
    if (!settings.smartSuggestions) return;
    final old = settings.usage[key];
    await update((s) {
      s.usage[key] = UsageEntry((old?.count ?? 0) + 1, at);
      if (s.usage.length > 100) {
        final oldest = s.usage.entries.reduce(
          (a, b) => a.value.lastUsed.isBefore(b.value.lastUsed) ? a : b,
        );
        s.usage.remove(oldest.key);
      }
    });
  }

  Future<void> clearUsage() => update((s) => s.usage.clear());

  /// Keys ranked by use, recent use weighing more: a use today counts
  /// fully, one a month ago about half. Transparent on purpose, so the UI
  /// can explain each suggestion with its count and last use.
  List<MapEntry<String, UsageEntry>> suggestions(DateTime now, {int max = 4}) {
    if (!settings.smartSuggestions) return const [];
    double score(UsageEntry e) {
      final days = now.difference(e.lastUsed).inHours / 24;
      return e.count / (1 + days / 30);
    }

    final entries =
        settings.usage.entries.where((e) => e.value.count >= 2).toList()
          ..sort((a, b) => score(b.value).compareTo(score(a.value)));
    return entries.take(max).toList();
  }
}
