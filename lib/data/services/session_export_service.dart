import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:file_selector/file_selector.dart';

import '../repositories/session_repository.dart';

class SessionImportResult {
  const SessionImportResult({
    required this.importedCount,
    required this.skippedCount,
  });

  final int importedCount;
  final int skippedCount;
}

const _jsonTypeGroup = XTypeGroup(label: 'JSON', extensions: ['json']);

/// Exports/imports the full local session history as a single JSON file, so
/// it can be backed up or moved between devices without an account. Mirrors
/// [FeedbackService]'s shape: a singleton with test-injectable override
/// hooks, since this repo has no mocking framework and file_selector's
/// platform channel can't run in `flutter test`.
class SessionExportService {
  SessionExportService._();
  static final instance = SessionExportService._();

  /// Test hook: returns the path saved to, or null if the user cancelled.
  Future<String?> Function({
    required String suggestedName,
    required Uint8List bytes,
  })?
  saveFileOverride;

  /// Test hook: returns the picked file's bytes, or null if cancelled.
  Future<Uint8List?> Function()? pickFileOverride;

  Future<String> buildExportJson({SessionRepository? repository}) async {
    final repo = repository ?? SessionRepository.instance;
    final timers = await repo.getTimerSessions();
    final focuses = await repo.getFocusSessions();
    return jsonEncode({
      'schemaVersion': 1,
      'exportedAt': DateTime.now().toIso8601String(),
      'timerSessions': timers.map((s) => s.toJson()).toList(),
      'focusSessions': focuses.map((s) => s.toJson()).toList(),
    });
  }

  Future<bool> exportSessions({SessionRepository? repository}) async {
    try {
      final json = await buildExportJson(repository: repository);
      final bytes = Uint8List.fromList(utf8.encode(json));
      final fileName =
          'flip_focus_export_${DateTime.now().millisecondsSinceEpoch}.json';
      final path = await (saveFileOverride ?? _defaultSaveFile)(
        suggestedName: fileName,
        bytes: bytes,
      );
      return path != null;
    } on Object {
      return false;
    }
  }

  Future<SessionImportResult?> importSessions({
    SessionRepository? repository,
  }) async {
    final repo = repository ?? SessionRepository.instance;
    try {
      final bytes = await (pickFileOverride ?? _defaultPickFile)();
      if (bytes == null) return null;
      final decoded = jsonDecode(utf8.decode(bytes));
      if (decoded is! Map) return null;

      final existingTimerIds = (await repo.getTimerSessions())
          .map((s) => s.id)
          .toSet();
      final existingFocusIds = (await repo.getFocusSessions())
          .map((s) => s.id)
          .toSet();

      var imported = 0;
      var skipped = 0;

      for (final raw in (decoded['timerSessions'] as List? ?? const [])) {
        final session = SessionRepository.tryParseTimerSession(
          (raw as Map).cast<String, dynamic>(),
        );
        if (session == null || existingTimerIds.contains(session.id)) {
          skipped++;
          continue;
        }
        await repo.saveTimerSession(session, mirrorToServer: false);
        imported++;
      }

      for (final raw in (decoded['focusSessions'] as List? ?? const [])) {
        final session = SessionRepository.tryParseFocusSession(
          (raw as Map).cast<String, dynamic>(),
        );
        if (session == null || existingFocusIds.contains(session.id)) {
          skipped++;
          continue;
        }
        await repo.saveFocusSession(session, mirrorToServer: false);
        imported++;
      }

      return SessionImportResult(
        importedCount: imported,
        skippedCount: skipped,
      );
    } on Object {
      return null;
    }
  }

  Future<String?> _defaultSaveFile({
    required String suggestedName,
    required Uint8List bytes,
  }) async {
    final location = await getSaveLocation(
      acceptedTypeGroups: const [_jsonTypeGroup],
      suggestedName: suggestedName,
    );
    if (location == null) return null;
    await File(location.path).writeAsBytes(bytes);
    return location.path;
  }

  Future<Uint8List?> _defaultPickFile() async {
    final file = await openFile(acceptedTypeGroups: const [_jsonTypeGroup]);
    if (file == null) return null;
    return file.readAsBytes();
  }
}
