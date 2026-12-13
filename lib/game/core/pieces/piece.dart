import 'dart:math';

import 'package:octuplex/game/core/board/position.dart';

final class Piece {
  factory Piece(Iterable<Position> cells) {
    if (cells.isEmpty) throw ArgumentError('a piece needs at least one cell');
    final minCol = cells.map((p) => p.col).reduce(min);
    final minRow = cells.map((p) => p.row).reduce(min);
    return Piece._(
      Set.unmodifiable(
        cells.map((p) => Position(p.col - minCol, p.row - minRow)),
      ),
    );
  }

  factory Piece.fromRows(List<String> rows) => Piece([
    for (var row = 0; row < rows.length; row++)
      for (var col = 0; col < rows[row].length; col++)
        if (rows[row][col] == '#') Position(col, row),
  ]);

  Piece._(this.cells);

  final Set<Position> cells;

  int get width => cells.map((p) => p.col).reduce(max) + 1;
  int get height => cells.map((p) => p.row).reduce(max) + 1;

  Piece rotated() => Piece(cells.map((p) => Position(-p.row, p.col)));
  Piece mirrored() => Piece(cells.map((p) => Position(-p.col, p.row)));

  @override
  bool operator ==(Object other) =>
      other is Piece &&
      other.cells.length == cells.length &&
      other.cells.containsAll(cells);

  @override
  int get hashCode => Object.hashAllUnordered(cells);

  @override
  String toString() => [
    for (var row = 0; row < height; row++)
      [
        for (var col = 0; col < width; col++)
          cells.contains(Position(col, row)) ? '#' : '.',
      ].join(),
  ].join('/');
}
