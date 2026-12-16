import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:octuplex/game/view/tray/tray_axis.dart';

void main() {
  test('a wide strip lays the slots out in a row', () {
    expect(trayAxisFor(const Size(350, 200), slots: 3), Axis.horizontal);
  });

  test('a landscape phone column keeps a row', () {
    expect(trayAxisFor(const Size(460, 290), slots: 3), Axis.horizontal);
  });

  test('a landscape tablet column stacks the slots', () {
    expect(trayAxisFor(const Size(500, 700), slots: 3), Axis.vertical);
  });

  test('a square area prefers a row', () {
    expect(trayAxisFor(const Size(300, 300), slots: 3), Axis.horizontal);
  });
}
