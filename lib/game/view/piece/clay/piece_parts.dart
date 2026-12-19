import 'package:octuplex/game/core/board/position.dart';

List<Set<Position>> pieceParts(Set<Position> cells) {
  final remaining = {...cells};
  final parts = <Set<Position>>[];
  while (remaining.isNotEmpty) {
    final part = <Position>{};
    final queue = [remaining.first];
    while (queue.isNotEmpty) {
      final cell = queue.removeLast();
      if (!remaining.remove(cell)) continue;
      part.add(cell);
      queue.addAll([
        Position(cell.col - 1, cell.row),
        Position(cell.col + 1, cell.row),
        Position(cell.col, cell.row - 1),
        Position(cell.col, cell.row + 1),
      ]);
    }
    parts.add(part);
  }
  return parts;
}
