import 'package:flutter_test/flutter_test.dart';
import 'package:octuplex/game/core/board/position.dart';
import 'package:octuplex/game/core/pieces/piece.dart';
import 'package:octuplex/game/view/piece/outline/outline_loops.dart';

void main() {
  Set<Position> cells(List<String> rows) => Piece.fromRows(rows).cells;

  test('a single cell is one square loop', () {
    expect(outlineLoops(cells(['#'])), [
      [(x: 0, y: 0), (x: 1, y: 0), (x: 1, y: 1), (x: 0, y: 1)],
    ]);
  });

  test('neighbouring cells fuse across the gap', () {
    expect(outlineLoops(cells(['##'])), [
      [(x: 0, y: 0), (x: 3, y: 0), (x: 3, y: 1), (x: 0, y: 1)],
    ]);
  });

  test('a filled square fuses its middle gap crossing', () {
    final loops = outlineLoops(cells(['##', '##']));
    expect(loops, hasLength(1));
    expect(loops.single, hasLength(4));
  });

  test('an L shape has one concave corner', () {
    final loops = outlineLoops(cells(['#.', '##']));
    expect(loops, hasLength(1));
    expect(loops.single, hasLength(6));
    expect(loops.single, contains((x: 1, y: 2)));
  });

  test('diagonal cells stay apart', () {
    expect(
      outlineLoops({const Position(0, 0), const Position(1, 1)}),
      hasLength(2),
    );
  });

  test('a piece split by a cleared line becomes two loops', () {
    expect(
      outlineLoops({const Position(0, 0), const Position(0, 2)}),
      hasLength(2),
    );
  });
}
