import 'package:material_ui/material_ui.dart';
import 'package:octuplex/game/core/board/position.dart';

final class BoardGeometry {
  const BoardGeometry({required this.side, required this.cells});

  final double side;
  final int cells;

  static const _gapRatio = 0.1;
  static const _cornerRatio = 0.2;

  double get gap => side / cells * _gapRatio;
  double get cell => (side - gap * (cells + 1)) / cells;
  double get step => cell + gap;
  Radius get cornerRadius => Radius.circular(cell * _cornerRatio);

  Rect cellRect(Position position) => Rect.fromLTWH(
    gap + position.col * step,
    gap + position.row * step,
    cell,
    cell,
  );

  Position nearestCell(Offset topLeft) => Position(
    ((topLeft.dx - gap) / step).round(),
    ((topLeft.dy - gap) / step).round(),
  );

  @override
  bool operator ==(Object other) =>
      other is BoardGeometry && other.side == side && other.cells == cells;

  @override
  int get hashCode => Object.hash(side, cells);
}
