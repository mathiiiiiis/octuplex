import 'package:flutter_test/flutter_test.dart';
import 'package:octuplex/game/core/board/position.dart';
import 'package:octuplex/game/core/pieces/piece.dart';
import 'package:octuplex/game/view/piece/clay/piece_parts.dart';

void main() {
  test('a whole piece is one part', () {
    final cells = Piece.fromRows(['###', '#..']).cells;
    expect(pieceParts(cells), [cells]);
  });

  test('a piece split by a cleared column becomes two parts', () {
    final parts = pieceParts({
      const Position(0, 0),
      const Position(2, 0),
      const Position(3, 0),
    });
    expect(
      parts,
      unorderedEquals([
        {const Position(0, 0)},
        {const Position(2, 0), const Position(3, 0)},
      ]),
    );
  });

  test('diagonal cells are separate parts', () {
    expect(
      pieceParts({const Position(0, 0), const Position(1, 1)}),
      hasLength(2),
    );
  });
}
