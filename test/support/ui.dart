import 'package:flip_focus/core/widgets/flip_clock.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// A tall portrait phone (450x1000 dp), so the shell shows the bottom bar rather
/// than the side rail it uses on wide screens.
void usePhoneSurface(WidgetTester tester) {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 2.4;
  addTearDown(tester.view.reset);
}

/// The flip-clock read-out showing exactly [text] (e.g. "09:58").
Finder findClock(String text) => find.byWidgetPredicate(
  (w) => w is TimerDisplay && w.text == text,
  description: 'TimerDisplay "$text"',
);
