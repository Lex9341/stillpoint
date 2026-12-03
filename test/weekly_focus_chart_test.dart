import 'package:stillpoint/features/stats/widgets/daily_focus_chart.dart';
import 'package:stillpoint/features/stats/widgets/weekly_focus_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final today = DateTime.now();
  final byDay = <DateTime, int>{
    DateTime(today.year, today.month, today.day): 1800,
    DateTime(
      today.year,
      today.month,
      today.day,
    ).subtract(const Duration(days: 2)): 900,
  };

  testWidgets('WeeklyFocusChart renders without throwing', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: WeeklyFocusChart(byDay: byDay)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(WeeklyFocusChart), findsOneWidget);
  });

  testWidgets('WeeklyFocusChart renders with empty data', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: WeeklyFocusChart(byDay: {})),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(WeeklyFocusChart), findsOneWidget);
  });

  testWidgets('DailyFocusChart renders without throwing', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: DailyFocusChart(byDay: byDay)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(DailyFocusChart), findsOneWidget);
  });

  testWidgets('DailyFocusChart renders with empty data', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: DailyFocusChart(byDay: {})),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(DailyFocusChart), findsOneWidget);
  });
}
