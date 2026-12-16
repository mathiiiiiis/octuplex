import 'package:octuplex/game/core/board/position.dart';

typedef LatticePoint = ({int x, int y});

List<List<LatticePoint>> outlineLoops(Set<Position> cells) {
  bool filled(int i, int j) {
    final cols = i.isEven ? [i ~/ 2] : [(i - 1) ~/ 2, (i + 1) ~/ 2];
    final rows = j.isEven ? [j ~/ 2] : [(j - 1) ~/ 2, (j + 1) ~/ 2];
    return cols.every(
      (col) => rows.every((row) => cells.contains(Position(col, row))),
    );
  }

  final tiles = {
    for (final cell in cells)
      for (var i = cell.col * 2 - 1; i <= cell.col * 2 + 1; i++)
        for (var j = cell.row * 2 - 1; j <= cell.row * 2 + 1; j++)
          if (filled(i, j)) (x: i, y: j),
  };

  final edges = <LatticePoint, LatticePoint>{};
  for (final (:x, :y) in tiles) {
    if (!tiles.contains((x: x, y: y - 1))) {
      edges[(x: x, y: y)] = (x: x + 1, y: y);
    }
    if (!tiles.contains((x: x + 1, y: y))) {
      edges[(x: x + 1, y: y)] = (x: x + 1, y: y + 1);
    }
    if (!tiles.contains((x: x, y: y + 1))) {
      edges[(x: x + 1, y: y + 1)] = (x: x, y: y + 1);
    }
    if (!tiles.contains((x: x - 1, y: y))) {
      edges[(x: x, y: y + 1)] = (x: x, y: y);
    }
  }

  final loops = <List<LatticePoint>>[];
  while (edges.isNotEmpty) {
    final start = edges.keys.first;
    final loop = <LatticePoint>[];
    var point = start;
    do {
      loop.add(point);
      point = edges.remove(point)!;
    } while (point != start); //holy fußgesteuerte Schleife (insider btw)
    loops.add(_corners(loop));
  }
  return loops;
}

List<LatticePoint> _corners(List<LatticePoint> loop) => [
  for (var i = 0; i < loop.length; i++)
    if (!_isStraight(
      loop[(i - 1) % loop.length],
      loop[i],
      loop[(i + 1) % loop.length],
    ))
      loop[i],
];

bool _isStraight(LatticePoint a, LatticePoint b, LatticePoint c) =>
    (a.x == b.x && b.x == c.x) || (a.y == b.y && b.y == c.y);
