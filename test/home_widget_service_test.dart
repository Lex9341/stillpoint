import 'package:flip_focus/data/services/home_widget_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parses the widget start link', () {
    expect(
      HomeWidgetService.startMinutesFrom(
        Uri.parse('flipfocus://start?minutes=25'),
      ),
      25,
    );
  });

  test('ignores other links and out-of-range minutes', () {
    for (final link in [
      null,
      'flipfocus://open',
      'https://start?minutes=25',
      'flipfocus://start',
      'flipfocus://start?minutes=0',
      'flipfocus://start?minutes=5000',
      'flipfocus://start?minutes=abc',
    ]) {
      expect(
        HomeWidgetService.startMinutesFrom(
          link == null ? null : Uri.parse(link),
        ),
        isNull,
        reason: link,
      );
    }
  });
}
