import 'dart:math';

import 'package:material_ui/material_ui.dart';

import 'package:octuplex/game/core/board/position.dart';
import 'package:octuplex/game/view/board/board_geometry.dart';
import 'package:octuplex/game/view/piece/outline/outline_loops.dart';

Path pieceOutline(Set<Position> cells, BoardGeometry geometry) {
  final path = Path();
  for (final loop in outlineLoops(cells)) {
    _addRoundedLoop(path, [
      for (final point in loop) _toOffset(point, geometry),
    ], geometry.pieceCorner.x);
  }
  return path;
}

Offset _toOffset(LatticePoint point, BoardGeometry geometry) =>
    Offset(_toPixel(point.x, geometry), _toPixel(point.y, geometry));

double _toPixel(int line, BoardGeometry geometry) {
  final edge = geometry.margin + line ~/ 2 * geometry.step;
  return line.isEven ? edge : edge + geometry.cell;
}

void _addRoundedLoop(Path path, List<Offset> corners, double radius) {
  final count = corners.length;
  for (var i = 0; i <= count; i++) {
    final previous = corners[(i - 1) % count];
    final corner = corners[i % count];
    final next = corners[(i + 1) % count];
    final incoming = corner - previous;
    final outgoing = next - corner;
    final r = min(radius, min(incoming.distance, outgoing.distance) / 2);
    final entry = corner - incoming / incoming.distance * r;
    final exit = corner + outgoing / outgoing.distance * r;
    if (i == 0) {
      path.moveTo(exit.dx, exit.dy);
      continue;
    }
    path
      ..lineTo(entry.dx, entry.dy)
      ..arcToPoint(
        exit,
        radius: Radius.circular(r),
        clockwise: incoming.dx * outgoing.dy - incoming.dy * outgoing.dx > 0,
      );
  }
  path.close();
}
