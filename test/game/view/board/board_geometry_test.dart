import 'package:flutter_test/flutter_test.dart';
import 'package:octuplex/game/core/board/position.dart';
import 'package:octuplex/game/core/pieces/piece.dart';
import 'package:octuplex/game/view/board/board_geometry.dart';

void main() {
  const geometry = BoardGeometry(side: 330, cells: 8);

  test('cells and gaps add up to the full side', () {
    expect(
      geometry.cell * 8 + geometry.gap * 9,
      moreOrLessEquals(geometry.side),
    );
  });

  test('the first cell starts one gap in', () {
    expect(
      geometry.cellRect(const Position(0, 0)).topLeft,
      Offset(geometry.gap, geometry.gap),
    );
  });

  test('the last cell ends one gap before the edge', () {
    final last = geometry.cellRect(const Position(7, 7));
    expect(last.right, moreOrLessEquals(geometry.side - geometry.gap));
    expect(last.bottom, moreOrLessEquals(geometry.side - geometry.gap));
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
