import 'dart:convert';

import 'package:stillpoint/app.dart';
import 'package:stillpoint/data/local/session_local_storage.dart';
import 'package:stillpoint/data/models/running_checkpoint.dart';
import 'package:stillpoint/data/repositories/app_preferences_repository.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<void> pumpWithCheckpoint(
    WidgetTester tester,
    RunningCheckpoint checkpoint,
  ) async {
    SharedPreferences.setMockInitialValues({
      SessionLocalStorage.checkpointKey: jsonEncode(checkpoint.toJson()),
    });
    await AppPreferencesRepository.instance.initialize();
    await AppPreferencesRepository.instance.setLanguage('en');
    await tester.pumpWidget(const StillpointApp());
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Continue'));
    await tester.pumpAndSettle();
  }

  testWidgets('a timer checkpoint that was paused stays paused after Resume', (
    tester,
  ) async {
    final startedAt = DateTime.now().subtract(const Duration(minutes: 5));
    await pumpWithCheckpoint(
      tester,
      RunningCheckpoint(
        type: CheckpointType.timer,
        startedAt: startedAt,
        savedAt: startedAt.add(const Duration(minutes: 2)),
        wasRunning: false,
        plannedSeconds: 600,
        accumulatedSeconds: 120,
      ),
    );

    // Paused checkpoints reveal the controls immediately (no tap needed)
    // and must offer "Resume", not "Pause" - i.e. the countdown must not
    // have auto-started just because the app relaunched.
    expect(find.text('Resume'), findsOneWidget);
    expect(find.text('Pause'), findsNothing);
  });

  testWidgets('a focus checkpoint that was paused stays paused after Resume', (
    tester,
  ) async {
    final startedAt = DateTime.now().subtract(const Duration(minutes: 5));
    await pumpWithCheckpoint(
      tester,
      RunningCheckpoint(
        type: CheckpointType.focus,
        startedAt: startedAt,
        savedAt: startedAt.add(const Duration(minutes: 2)),
        wasRunning: false,
        plannedSeconds: 1500,
        accumulatedSeconds: 0,
        breakSeconds: 300,
        cyclesPlanned: 4,
        cyclesCompleted: 1,
        remainingInPhaseSeconds: 900,
        focusCompletedSeconds: 600,
      ),
    );

    expect(find.text('Resume'), findsOneWidget);
    expect(find.text('Pause'), findsNothing);
  });
}
