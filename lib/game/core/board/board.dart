import 'package:octuplex/game/core/board/block.dart';
import 'package:octuplex/game/core/board/position.dart';

final class Board {
  Board.empty(this.size)
    : assert(size > 0),
      _cells = List<Block?>.filled(size * size, null);

  Board._(this.size, this._cells);

  final int size;
  final List<Block?> _cells;

  bool contains(Position position) =>
      position.col >= 0 &&
      position.col < size &&
      position.row >= 0 &&
      position.row < size;

  Block? blockAt(Position position) => _cells[_indexOf(position)];

  bool isEmptyAt(Position position) => blockAt(position) == null;

  Board withBlocks(Map<Position, Block> blocks) {
    final cells = List<Block?>.of(_cells);
    for (final MapEntry(key: position, value: block) in blocks.entries) {
      cells[_indexOf(position)] = block;
    }
    return Board._(size, List.unmodifiable(cells));
  }

  Board withoutBlocks(Iterable<Position> positions) {
    final cells = List<Block?>.of(_cells);
    for (final position in positions) {
      cells[_indexOf(position)] = null;
    }
    return Board._(size, List.unmodifiable(cells));
  }

  int _indexOf(Position position) {
    if (!contains(position)) {
      throw RangeError('$position is outside the ${size}x$size board');
    }
    return position.row * size + position.col;
  }

  @override
  bool operator ==(Object other) {
    if (other is! Board || other.size != size) return false;
    for (var i = 0; i < _cells.length; i++) {
      if (other._cells[i] != _cells[i]) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(size, Object.hashAll(_cells));
}
