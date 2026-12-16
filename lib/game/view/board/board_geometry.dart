import 'package:material_ui/material_ui.dart';
import 'package:octuplex/game/core/board/position.dart';
import 'package:octuplex/game/core/pieces/piece.dart';

final class BoardGeometry {
  const BoardGeometry({required this.side, required this.cells});

  final double side;
  final int cells;

  static const _gapInCells = 0.1;
  static const _marginInGaps = 3;
  static const _pieceCornerInCells = 0.3;
  static const _cellCornerInCells = 0.27;
  static const _boardCornerInCells = 0.67; //HAHAHAHAHAHAH kms

  double get cell =>
      side / (cells + _gapInCells * (cells - 1 + _marginInGaps * 2));
  double get gap => cell * _gapInCells;
  double get margin => gap * _marginInGaps;
  double get step => cell + gap;

  Radius get pieceCorner => Radius.circular(cell * _pieceCornerInCells);
  Radius get cellCorner => Radius.circular(cell * _cellCornerInCells);
  Radius get boardCorner => Radius.circular(cell * _boardCornerInCells);

  Rect cellRect(Position position) => Rect.fromLTWH(
    margin + position.col * step,
    margin + position.row * step,
    cell,
    cell,
  );

  Offset pieceBottomCenter(Piece piece) =>
      Offset((piece.width * step - gap) / 2, piece.height * step - gap);

  Position nearestCell(Offset topLeft) => Position(
    ((topLeft.dx - margin) / step).round(),
    ((topLeft.dy - margin) / step).round(),
  );

  @override
  bool operator ==(Object other) =>
      other is BoardGeometry && other.side == side && other.cells == cells;

  @override
  int get hashCode => Object.hash(side, cells);
}
