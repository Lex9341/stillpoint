import 'package:stillpoint/data/services/flip_detector.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final t0 = DateTime(2026);
  DateTime at(int ms) => t0.add(Duration(milliseconds: ms));

  test('settling face down for the hold time reports face down once', () {
    final machine = FlipStateMachine();
    expect(machine.add(-9.8, at(0)), isNull);
    expect(machine.add(-9.7, at(200)), isNull);
    expect(machine.add(-9.8, at(400)), isTrue);
    expect(machine.add(-9.8, at(600)), isNull);
    expect(machine.isFaceDown, isTrue);
  });

  test('a brief dip below the threshold is ignored', () {
    final machine = FlipStateMachine();
    machine.add(-9.0, at(0));
    machine.add(-9.0, at(150));
    // Back up before the hold time elapsed: the candidate resets.
    expect(machine.add(9.8, at(200)), isNull);
    expect(machine.add(-9.0, at(300)), isNull);
    expect(machine.add(-9.0, at(650)), isNull);
    expect(machine.add(-9.0, at(700)), isTrue);
  });

  test('picking the phone up reports face up after the up hold time', () {
    final machine = FlipStateMachine()..isFaceDown = true;
    expect(machine.add(5.0, at(0)), isNull);
    expect(machine.add(6.0, at(299)), isNull);
    expect(machine.add(7.0, at(300)), isFalse);
    expect(machine.isFaceDown, isFalse);
  });

  test('readings between the thresholds never change the state', () {
    final machine = FlipStateMachine()..isFaceDown = true;
    // A tilted phone lying on something uneven: below upThreshold.
    for (var ms = 0; ms < 3000; ms += 100) {
      expect(machine.add(-5.0, at(ms)), isNull);
    }
    expect(machine.isFaceDown, isTrue);
  });

  test('a slanted desk still reads as face down', () {
    final machine = FlipStateMachine();
    // About 40° off flat: raw z is only -7.5, but most of gravity.
    machine.add(-7.5, at(0), g: 9.8);
    expect(machine.add(-7.5, at(400), g: 9.8), isTrue);
  });

  test('readings while the phone is moving are ignored', () {
    final machine = FlipStateMachine();
    machine.add(-15, at(0), g: 20);
    expect(machine.add(-15, at(600), g: 20), isNull);
    expect(machine.isFaceDown, isFalse);
  });
}
