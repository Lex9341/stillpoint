import 'dart:convert';
import 'dart:typed_data';

import 'package:stillpoint/data/models/focus_session.dart';
import 'package:stillpoint/data/models/timer_session.dart';
import 'package:stillpoint/data/repositories/session_repository.dart';
import 'package:stillpoint/data/services/session_export_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  tearDown(() {
    SessionExportService.instance.saveFileOverride = null;
    SessionExportService.instance.pickFileOverride = null;
  });

  TimerSession timer(String id, {DateTime? endedAt}) {
    final now = endedAt ?? DateTime.now();
    return TimerSession(
      id: id,
      createdAt: now,
      startedAt: now,
      endedAt: now,
      plannedSeconds: 600,
      completedSeconds: 600,
      isFinished: true,
      sessionType: SessionType.timer,
    );
  }

  FocusSession focus(String id, {DateTime? endedAt}) {
    final now = endedAt ?? DateTime.now();
    return FocusSession(
      id: id,
      createdAt: now,
      endedAt: now,
      focusSeconds: 1500,
      breakSeconds: 300,
      cyclesPlanned: 1,
      cyclesCompleted: 1,
      totalFocusCompletedSeconds: 1500,
      isFinished: true,
    );
  }

  test('exportSessions writes valid round-trippable JSON', () async {
    final repository = SessionRepository();
    await repository.saveTimerSession(timer('t1'), mirrorToServer: false);
    await repository.saveFocusSession(focus('f1'), mirrorToServer: false);

    Uint8List? captured;
    SessionExportService.instance.saveFileOverride =
        ({required suggestedName, required bytes}) async {
          captured = bytes;
          return '/fake/$suggestedName';
        };

    final ok = await SessionExportService.instance.exportSessions(
      repository: repository,
    );

    expect(ok, isTrue);
    expect(captured, isNotNull);
    final decoded = jsonDecode(utf8.decode(captured!)) as Map;
    expect(decoded['schemaVersion'], 1);
    expect((decoded['timerSessions'] as List), hasLength(1));
    expect((decoded['focusSessions'] as List), hasLength(1));
  });

  test(
    'exportSessions returns false when the user cancels the save dialog',
    () async {
      final repository = SessionRepository();
      SessionExportService.instance.saveFileOverride = ({
        required suggestedName,
        required bytes,
      }) async => null;

      final ok = await SessionExportService.instance.exportSessions(
        repository: repository,
      );

      expect(ok, isFalse);
    },
  );

  test('importSessions skips ids already present locally', () async {
    final repository = SessionRepository();
    await repository.saveTimerSession(timer('existing'), mirrorToServer: false);

    final payload = jsonEncode({
      'schemaVersion': 1,
      'timerSessions': [timer('existing').toJson(), timer('new-one').toJson()],
      'focusSessions': <Object?>[],
    });
    SessionExportService.instance.pickFileOverride = () async =>
        Uint8List.fromList(utf8.encode(payload));

    final result = await SessionExportService.instance.importSessions(
      repository: repository,
    );

    expect(result, isNotNull);
    expect(result!.importedCount, 1);
    expect(result.skippedCount, 1);
    expect(await repository.getTimerSessions(), hasLength(2));
  });

  test('importSessions tolerates a corrupted entry among good ones', () async {
    final repository = SessionRepository();
    final payload = jsonEncode({
      'schemaVersion': 1,
      'timerSessions': [
        {'id': 'missing-fields'},
        timer('good-timer').toJson(),
      ],
      'focusSessions': <Object?>[],
    });
    SessionExportService.instance.pickFileOverride = () async =>
        Uint8List.fromList(utf8.encode(payload));

    final result = await SessionExportService.instance.importSessions(
      repository: repository,
    );

    expect(result, isNotNull);
    expect(result!.importedCount, 1);
    expect(result.skippedCount, 1);
    expect(await repository.getTimerSessions(), hasLength(1));
  });

  test(
    'importSessions returns null when the user cancels the picker',
    () async {
      final repository = SessionRepository();
      SessionExportService.instance.pickFileOverride = () async => null;

      final result = await SessionExportService.instance.importSessions(
        repository: repository,
      );

      expect(result, isNull);
    },
  );

  test('export then clear then import restores all sessions', () async {
    final repository = SessionRepository();
    await repository.saveTimerSession(timer('t1'), mirrorToServer: false);
    await repository.saveFocusSession(focus('f1'), mirrorToServer: false);

    Uint8List? exported;
    SessionExportService.instance.saveFileOverride =
        ({required suggestedName, required bytes}) async {
          exported = bytes;
          return '/fake/$suggestedName';
        };
    await SessionExportService.instance.exportSessions(repository: repository);

    await repository.deleteAllSessions();
    expect(await repository.getAllSessions(), isEmpty);

    SessionExportService.instance.pickFileOverride = () async => exported;
    final result = await SessionExportService.instance.importSessions(
      repository: repository,
    );

    expect(result!.importedCount, 2);
    expect(await repository.getAllSessions(), hasLength(2));
  });
}
