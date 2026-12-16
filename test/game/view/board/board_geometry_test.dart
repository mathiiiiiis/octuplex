import 'package:flutter_test/flutter_test.dart';
import 'package:octuplex/game/core/board/position.dart';
import 'package:octuplex/game/core/pieces/piece.dart';
import 'package:octuplex/game/view/board/board_geometry.dart';

void main() {
  const geometry = BoardGeometry(side: 330, cells: 8);

  test('cells, gaps and margins add up to the full side', () {
    expect(
      geometry.cell * 8 + geometry.gap * 7 + geometry.margin * 2,
      moreOrLessEquals(geometry.side),
    );
  });

  test('a 279 board has 30 cells, 3 gaps and a 9 margin', () {
    const design = BoardGeometry(side: 279, cells: 8);
    expect(design.cell, moreOrLessEquals(30));
    expect(design.gap, moreOrLessEquals(3));
    expect(design.margin, moreOrLessEquals(9));
  });

  test('the first cell starts one margin in', () {
    final first = geometry.cellRect(const Position(0, 0));
    expect(first.left, moreOrLessEquals(geometry.margin));
    expect(first.top, moreOrLessEquals(geometry.margin));
  });

  test('the last cell ends one margin before the edge', () {
    final last = geometry.cellRect(const Position(7, 7));
    expect(last.right, moreOrLessEquals(geometry.side - geometry.margin));
    expect(last.bottom, moreOrLessEquals(geometry.side - geometry.margin));
  });

  test('neighbouring cells are one step apart', () {
    final a = geometry.cellRect(const Position(2, 5));
    final b = geometry.cellRect(const Position(3, 6));
    expect(b.left - a.left, moreOrLessEquals(geometry.step));
    expect(b.top - a.top, moreOrLessEquals(geometry.step));
  });

  test('nearestCell finds the cell a piece corner is closest to', () {
    final cell = geometry.cellRect(const Position(3, 4));
    expect(geometry.nearestCell(cell.topLeft), const Position(3, 4));
    expect(
      geometry.nearestCell(cell.topLeft + Offset(geometry.step * 0.4, 0)),
      const Position(3, 4),
    );
    expect(
      geometry.nearestCell(cell.topLeft + Offset(geometry.step * 0.6, 0)),
      const Position(4, 4),
    );
  });

  test('nearestCell can land outside the board', () {
    expect(geometry.nearestCell(Offset(-geometry.step, 0)).col, -1);
  });

  test('pieceBottomCenter sits under the middle of the piece', () {
    final piece = Piece.fromRows(['##', '#.', '#.']);
    final anchor = geometry.pieceBottomCenter(piece);
    expect(anchor.dx, moreOrLessEquals((2 * geometry.step - geometry.gap) / 2));
    expect(anchor.dy, moreOrLessEquals(3 * geometry.step - geometry.gap));
  });
}
