import 'dart:convert';

import 'package:stillpoint/app.dart';
import 'package:stillpoint/data/local/session_local_storage.dart';
import 'package:stillpoint/data/models/timer_session.dart';
import 'package:stillpoint/data/repositories/app_preferences_repository.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    final now = DateTime.now();
    SharedPreferences.setMockInitialValues({
      SessionLocalStorage.timerKey: [
        jsonEncode(
          TimerSession(
            id: 'history-1',
            createdAt: now,
            startedAt: now,
            endedAt: now,
            plannedSeconds: 600,
            completedSeconds: 600,
            isFinished: true,
            sessionType: SessionType.timer,
          ).toJson(),
        ),
      ],
    });
    await AppPreferencesRepository.instance.initialize();
    await AppPreferencesRepository.instance.setLanguage('en');
  });

  testWidgets('History screen deletes all sessions and shows empty state', (
    tester,
  ) async {
    usePhoneSurface(tester);
    await tester.pumpWidget(const StillpointApp());
    await tester.pumpAndSettle();

    await _tapDestination(tester, 2);
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('View all'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('View all'));
    await tester.pumpAndSettle();

    expect(find.text('History'), findsOneWidget);
    expect(find.byIcon(Icons.delete_outline), findsOneWidget);

    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete all'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    expect(
      find.text('No sessions yet. Finished and stopped sessions appear here.'),
      findsOneWidget,
    );
  });

  testWidgets('History screen filters by type and finished state', (
    tester,
  ) async {
    usePhoneSurface(tester);
    final now = DateTime.now();
    SharedPreferences.setMockInitialValues({
      SessionLocalStorage.timerKey: [
        jsonEncode(
          TimerSession(
            id: 'finished-timer',
            createdAt: now,
            startedAt: now,
            endedAt: now,
            plannedSeconds: 600,
            completedSeconds: 600,
            isFinished: true,
            sessionType: SessionType.timer,
          ).toJson(),
        ),
        jsonEncode(
          TimerSession(
            id: 'partial-timer',
            createdAt: now,
            startedAt: now,
            endedAt: now.subtract(const Duration(minutes: 1)),
            plannedSeconds: 600,
            completedSeconds: 300,
            isFinished: false,
            sessionType: SessionType.timer,
          ).toJson(),
        ),
      ],
    });
    await AppPreferencesRepository.instance.initialize();
    await AppPreferencesRepository.instance.setLanguage('en');

    await tester.pumpWidget(const StillpointApp());
    await tester.pumpAndSettle();

    await _tapDestination(tester, 2);
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('View all'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('View all'));
    await tester.pumpAndSettle();

    // Both sessions visible before filtering.
    expect(find.byIcon(Icons.delete_outline), findsNWidgets(2));

    await tester.tap(find.widgetWithText(FilterChip, 'Finished'));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.delete_outline), findsOneWidget);
  });
}

Future<void> _tapDestination(WidgetTester tester, int index) async {
  final navigationBar = find.byType(NavigationBar);
  final topLeft = tester.getTopLeft(navigationBar);
  final size = tester.getSize(navigationBar);
  await tester.tapAt(
    topLeft + Offset(size.width * ((index + 0.5) / 4), size.height / 2),
  );
}
