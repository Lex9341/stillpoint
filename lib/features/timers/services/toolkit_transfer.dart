import 'dart:convert';

import '../../../core/time/timer_program.dart';
import '../../../data/models/activity_record.dart';
import '../../../data/repositories/activity_repository.dart';
import '../../../data/repositories/program_library_repository.dart';
import '../../../data/repositories/toolkit_settings_repository.dart';

/// What an export contains.
class ExportSelection {
  const ExportSelection({
    this.settings = true,
    this.presets = true,
    this.programs = true,
    this.history = true,
    this.historySince,
  });

  final bool settings;
  final bool presets;
  final bool programs;
  final bool history;

  /// Only history entries started at or after this; null for all.
  final DateTime? historySince;
}

/// A parsed, validated import file, shown to the user before anything
/// changes.
class ImportPreview {
  const ImportPreview({
    required this.programs,
    required this.records,
    required this.settings,
    required this.presets,
    required this.invalid,
  });

  final List<TimerProgram> programs;
  final List<ActivityRecord> records;
  final ToolkitSettings? settings;
  final List<QuickPreset>? presets;

  /// Entries that failed validation and will be skipped.
  final int invalid;

  bool get isEmpty =>
      programs.isEmpty &&
      records.isEmpty &&
      settings == null &&
      presets == null;
}

/// JSON export/import of toolkit data and CSV export of history.
///
/// An import file is data only: programs and records go through the same
/// strict parsers as storage (types, ranges, lengths checked; unknown fields
/// ignored), so a file can describe durations and labels but never make the
/// app do anything else.
abstract final class ToolkitTransfer {
  static const format = 'stillpoint.toolkit';

  /// Files exported before the rename to Stillpoint.
  static const legacyFormat = 'flipfocus.toolkit';
  static const version = 1;
  static const maxFileBytes = 5 * 1024 * 1024;

  static Map<String, dynamic> programsDocument(List<TimerProgram> programs) => {
    'format': format,
    'version': version,
    'exportedAt': DateTime.now().toUtc().toIso8601String(),
    'programs': [for (final p in programs) p.toJson()],
  };

  static Map<String, dynamic> buildExport(
    ExportSelection selection, {
    ToolkitSettings? settings,
    List<TimerProgram>? programs,
    List<ActivityRecord>? records,
  }) {
    final s = settings ?? ToolkitSettingsRepository.instance.settings;
    final settingsJson = s.toJson()..remove('usage');
    final presets = settingsJson.remove('quickPresets');
    return {
      'format': format,
      'version': version,
      'exportedAt': DateTime.now().toUtc().toIso8601String(),
      if (selection.settings) 'settings': settingsJson,
      if (selection.presets) 'quickPresets': presets,
      if (selection.programs)
        'programs': [
          for (final p
              in programs ?? ProgramLibraryRepository.instance.programs)
            p.toJson(),
        ],
      if (selection.history)
        'history': [
          for (final r in records ?? ActivityRepository.instance.records)
            if (selection.historySince == null ||
                !r.startedAt.isBefore(selection.historySince!))
              r.toJson(),
        ],
    };
  }

  /// Throws [FormatException] when the file isn't a toolkit export at all;
  /// individual bad entries are counted in [ImportPreview.invalid] instead.
  static ImportPreview parse(List<int> bytes) {
    if (bytes.length > maxFileBytes) throw const FormatException('size');
    final Object? decoded;
    try {
      decoded = jsonDecode(utf8.decode(bytes));
    } on Object {
      throw const FormatException('json');
    }
    if (decoded is! Map<String, dynamic> ||
        (decoded['format'] != format && decoded['format'] != legacyFormat)) {
      throw const FormatException('format');
    }
    final fileVersion = decoded['version'];
    if (fileVersion is! int || fileVersion < 1 || fileVersion > version) {
      throw const FormatException('version');
    }
    var invalid = 0;
    final programs = <TimerProgram>[];
    for (final p in decoded['programs'] as List? ?? const []) {
      try {
        programs.add(TimerProgram.fromJson(p as Map<String, dynamic>));
      } on Object {
        invalid++;
      }
    }
    final records = <ActivityRecord>[];
    for (final r in decoded['history'] as List? ?? const []) {
      try {
        records.add(ActivityRecord.fromJson(r as Map<String, dynamic>));
      } on Object {
        invalid++;
      }
    }
    ToolkitSettings? settings;
    final rawSettings = decoded['settings'];
    if (rawSettings is Map<String, dynamic>) {
      settings = ToolkitSettings.fromJson(rawSettings);
    } else if (rawSettings != null) {
      invalid++;
    }
    List<QuickPreset>? presets;
    final rawPresets = decoded['quickPresets'];
    if (rawPresets is List) {
      presets = [for (final p in rawPresets) ?QuickPreset.fromJson(p)]
          .take(ToolkitSettings.maxPresets)
          .toList();
      invalid += rawPresets.length - presets.length;
      if (presets.isEmpty) presets = null;
    }
    return ImportPreview(
      programs: programs,
      records: records,
      settings: settings,
      presets: presets,
      invalid: invalid,
    );
  }

  /// Applies a confirmed preview. Returns (added, skipped). Settings keep
  /// the user's suggestion history, which is never exported.
  static Future<(int, int)> apply(ImportPreview preview) async {
    var added = 0;
    var skipped = preview.invalid;
    if (preview.programs.isNotEmpty) {
      final (a, s) = await ProgramLibraryRepository.instance.importPrograms(
        preview.programs,
      );
      added += a;
      skipped += s;
    }
    if (preview.records.isNotEmpty) {
      final a = await ActivityRepository.instance.addAll(preview.records);
      added += a;
      skipped += preview.records.length - a;
    }
    final settingsRepo = ToolkitSettingsRepository.instance;
    if (preview.settings != null || preview.presets != null) {
      final next = preview.settings ?? settingsRepo.settings;
      next.usage = settingsRepo.settings.usage;
      if (preview.presets != null) next.quickPresets = preview.presets!;
      if (preview.settings == null) {
        await settingsRepo.update((s) => s.quickPresets = next.quickPresets);
      } else {
        await settingsRepo.replace(next);
      }
      added++;
    }
    return (added, skipped);
  }

  /// History as CSV (RFC 4180 quoting), for spreadsheets.
  static String historyCsv(List<ActivityRecord> records) {
    String cell(Object? value) {
      final text = value?.toString() ?? '';
      final safe =
          // Spreadsheet formula injection: neutralize leading = + - @.
          text.isNotEmpty && '=+-@'.contains(text[0]) ? "'$text" : text;
      return safe.contains(RegExp('[",\n\r]'))
          ? '"${safe.replaceAll('"', '""')}"'
          : safe;
    }

    final rows = <List<Object?>>[
      [
        'id',
        'name',
        'mode',
        'category',
        'started',
        'ended',
        'planned_seconds',
        'active_seconds',
        'work_seconds',
        'stages_completed',
        'result',
        'project',
        'task',
        'rating',
        'note',
      ],
      for (final r in records)
        [
          r.id,
          r.name,
          r.mode.name,
          r.category.name,
          r.startedAt.toIso8601String(),
          r.endedAt.toIso8601String(),
          r.plannedSeconds,
          r.activeSeconds,
          r.workSeconds,
          r.stagesCompleted,
          r.reason.name,
          r.project,
          r.task,
          r.rating,
          r.note,
        ],
    ];
    return '${rows.map((row) => row.map(cell).join(',')).join('\r\n')}\r\n';
  }
}
