import 'package:flutter_test/flutter_test.dart';
import 'package:octuplex/game/core/board/position.dart';
import 'package:octuplex/game/core/pieces/piece.dart';
import 'package:octuplex/game/view/board/board_geometry.dart';
import 'package:octuplex/game/view/piece/outline/piece_outline.dart';

void main() {
  const geometry = BoardGeometry(side: 330, cells: 8);

  Offset center(int col, int row) =>
      geometry.cellRect(Position(col, row)).center;

  test('a single cell keeps the cell bounds', () {
    final path = pieceOutline({const Position(2, 3)}, geometry);
    final cell = geometry.cellRect(const Position(2, 3));
    expect(path.getBounds().left, moreOrLessEquals(cell.left, epsilon: 1e-3));
    expect(
      path.getBounds().bottom,
      moreOrLessEquals(cell.bottom, epsilon: 1e-3),
    );
  });

  test('outer corners are rounded', () {
    final cell = geometry.cellRect(const Position(0, 0));
    final path = pieceOutline({const Position(0, 0)}, geometry);
    expect(path.contains(cell.topLeft.translate(0.5, 0.5)), isFalse);
    expect(path.contains(cell.center), isTrue);
  });

  test('the gap between fused cells is filled', () {
    final path = pieceOutline(Piece.fromRows(['##']).cells, geometry);
    expect(path.contains((center(0, 0) + center(1, 0)) / 2), isTrue);
  });

  test('the inner corner of an L is rounded into the gap', () {
    final path = pieceOutline(Piece.fromRows(['#.', '##']).cells, geometry);
    final corner = Offset(
      geometry.cellRect(const Position(0, 0)).right,
      geometry.cellRect(const Position(0, 1)).top,
    );
    expect(path.contains(corner.translate(1, -1)), isTrue);
    expect(path.contains(center(1, 0)), isFalse);
  });

  test('diagonal cells do not fuse', () {
    final path = pieceOutline({
      const Position(0, 0),
      const Position(1, 1),
    }, geometry);
    expect(path.contains((center(0, 0) + center(1, 1)) / 2), isFalse);
  });
}
