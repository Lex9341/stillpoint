import 'package:stillpoint/data/services/home_widget_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parses the widget start link', () {
    expect(
      HomeWidgetService.startMinutesFrom(
        Uri.parse('stillpoint://start?minutes=25'),
      ),
      25,
    );
  });

  test('ignores other links and out-of-range minutes', () {
    for (final link in [
      null,
      'stillpoint://open',
      'https://start?minutes=25',
      'stillpoint://start',
      'stillpoint://start?minutes=0',
      'stillpoint://start?minutes=5000',
      'stillpoint://start?minutes=abc',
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
