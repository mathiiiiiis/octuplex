import 'package:flutter_test/flutter_test.dart';
import 'package:octuplex/game/view/tray/drag_lift.dart';

void main() {
  const step = 50.0;
  const full = step * 0.8;

  double liftAt(double fingerY) =>
      DragLift.at(fingerY: fingerY, screenBottom: 1000, step: step);

  test('lifts the full amount away from the bottom', () {
    expect(liftAt(500), full);
    expect(liftAt(1000 - full * 2), full);
  });

  test('has no lift at the screen bottom', () {
    expect(liftAt(1000), 0);
  });

  test('fades linearly towards the bottom', () {
    expect(liftAt(1000 - full), full / 2);
  });

  test('never lifts downwards below the screen', () {
    expect(liftAt(1010), 0);
  });
}
