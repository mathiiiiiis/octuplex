import 'package:flutter_test/flutter_test.dart';
import 'package:octuplex/game/core/board/block.dart';
import 'package:octuplex/game/core/board/block_color.dart';
import 'package:octuplex/game/core/board/board.dart';
import 'package:octuplex/game/core/board/position.dart';
import 'package:octuplex/game/core/rules/line_clear.dart';

void main() {
  const block = Block(color: BlockColor.mint, pieceId: 1);
  const other = Block(color: BlockColor.rose, pieceId: 2);

  Board withRow(Board board, int row) => board.withBlocks({
    for (var col = 0; col < board.size; col++) Position(col, row): block,
  });

  Board withCol(Board board, int col) => board.withBlocks({
    for (var row = 0; row < board.size; row++) Position(col, row): block,
  });

  test('a board without full lines stays the same', () {
    final board = Board.empty(
      8,
    ).withBlocks({for (var col = 0; col < 7; col++) Position(col, 0): block});
    final result = board.clearFullLines();
    expect(result.board, same(board));
    expect(result.lineCount, 0);
    expect(result.cells, isEmpty);
  });

  test('clears a full row', () {
    final result = withRow(Board.empty(8), 5).clearFullLines();
    expect(result.board, Board.empty(8));
    expect(result.rows, {5});
    expect(result.cols, isEmpty);
  });

  test('clears a full column', () {
    final result = withCol(Board.empty(8), 2).clearFullLines();
    expect(result.board, Board.empty(8));
    expect(result.cols, {2});
  });

  test('clears a raw and a column at once, sharing their crossing', () {
    final result = withCol(withRow(Board.empty(8), 3), 6).clearFullLines();
    expect(result.board, Board.empty(8));
    expect(result.lineCount, 2);
    expect(result.cells, hasLength(15));
  });

  test('clears several rows in one go', () {
    final result = withRow(withRow(Board.empty(8), 0), 7).clearFullLines();
    expect(result.rows, {0, 7});
    expect(result.board, Board.empty(8));
  });

  test('leaves blocks outside the cleared lines untouched', () {
    final board = withRow(
      Board.empty(8),
      4,
    ).withBlocks({const Position(1, 3): other, const Position(1, 5): other});
    final result = board.clearFullLines();
    expect(result.board.blockAt(const Position(1, 3)), other);
    expect(result.board.blockAt(const Position(1, 5)), other);
    expect(result.board.isEmptyAt(const Position(1, 4)), isTrue);
  });

  test('works on other board sizes', () {
    final result = withRow(Board.empty(4), 1).clearFullLines();
    expect(result.rows, {1});
    expect(result.cells, hasLength(4));
  });
}
