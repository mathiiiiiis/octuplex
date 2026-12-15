import 'package:octuplex/game/core/board/board.dart';
import 'package:octuplex/game/core/board/position.dart';

final class LineClearResult {
  const LineClearResult({
    required this.board,
    required this.rows,
    required this.cols,
    required this.cells,
  });

  final Board board;
  final Set<int> rows;
  final Set<int> cols;
  final Set<Position> cells;

  int get lineCount => rows.length + cols.length;
}

extension LineClear on Board {
  LineClearResult clearFullLines() {
    final range = Iterable<int>.generate(size);
    final rows = {
      for (final row in range)
        if (range.every((col) => !isEmptyAt(Position(col, row)))) row,
    };
    final cols = {
      for (final col in range)
        if (range.every((row) => !isEmptyAt(Position(col, row)))) col,
    };
    final cells = {
      for (final row in rows)
        for (final col in range) Position(col, row),
      for (final col in cols)
        for (final row in range) Position(col, row),
    };
    return LineClearResult(
      board: cells.isEmpty ? this : withoutBlocks(cells),
      rows: rows,
      cols: cols,
      cells: cells,
    );
  }
}
