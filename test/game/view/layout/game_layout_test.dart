import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:octuplex/game/view/layout/game_layout.dart';

void main() {
  group('isSideBySide', () {
    test('portrait phone and tablet stack', () {
      expect(GameLayout.isSideBySide(const Size(385, 860)), isFalse);
      expect(GameLayout.isSideBySide(const Size(800, 1280)), isFalse);
    });

    test('landscape phone and tablet go side by side', () {
      expect(GameLayout.isSideBySide(const Size(860, 365)), isTrue);
      expect(GameLayout.isSideBySide(const Size(1280, 860)), isTrue);
    });

    test('a square area stacks', () {
      expect(GameLayout.isSideBySide(const Size(600, 600)), isFalse);
    });
  });

  group('sideBoardSide', () {
    test('fills the height on a wide screen', () {
      expect(GameLayout.sideBoardSide(const Size(860, 385)), 385);
    });

    test('leaves room for score and tray when barely landscape', () {
      final side = GameLayout.sideBoardSide(const Size(700, 680));
      expect(side, lessThan(680));
      expect(700 - side, greaterThan(250));
    });
  });
}
