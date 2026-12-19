import 'package:material_ui/material_ui.dart';
import 'package:octuplex/game/core/board/block_color.dart';

import 'package:octuplex/game/core/board/board.dart';
import 'package:octuplex/game/core/board/position.dart';
import 'package:octuplex/game/core/rules/line_clear.dart';
import 'package:octuplex/game/core/rules/placement.dart';
import 'package:octuplex/game/view/board/board_geometry.dart';
import 'package:octuplex/game/view/board/board_ghost.dart';
import 'package:octuplex/game/view/board/clear/clear_glow.dart';
import 'package:octuplex/game/view/board/well/empty_cell.dart';
import 'package:octuplex/game/view/piece/clay/clay_piece.dart';
import 'package:octuplex/game/view/piece/ghost/ghost_piece.dart';
import 'package:octuplex/theme/colors/octuplex_colors.dart';

class BoardPainter extends CustomPainter {
  BoardPainter(this.board, this.ghost, this.colors);

  final Board board;
  final BoardGhost? ghost;
  final OctuplexColors colors;

  @override
  void paint(Canvas canvas, Size size) {
    final geometry = BoardGeometry(side: size.shortestSide, cells: board.size);

    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, geometry.boardCorner),
      Paint()..color = colors.board,
    );

    final ghost = this.ghost;
    final clearing = ghost == null
        ? const <Position>{}
        : board.place(ghost.trayPiece, ghost.origin).clearFullLines().cells;

    final pieces = <int, ({BlockColor color, Set<Position> cells})>{};
    for (var row = 0; row < board.size; row++) {
      for (var col = 0; col < board.size; col++) {
        final position = Position(col, row);
        final block = board.blockAt(position);
        if (block == null) {
          paintEmptyCell(
            canvas,
            rect: geometry.cellRect(position),
            corner: geometry.cellCorner,
            color: colors.cell,
          );
          continue;
        }
        if (clearing.contains(position)) continue;
        pieces
            .putIfAbsent(block.pieceId, () => (color: block.color, cells: {}))
            .cells
            .add(position);
      }
    }

    if (ghost != null) {
      paintClearGlow(
        canvas,
        cells: clearing,
        geometry: geometry,
        color: colors.blocks[ghost.trayPiece.color].base,
      );
    }

    for (final (:color, :cells) in pieces.values) {
      paintClayPiece(
        canvas,
        cells: cells,
        geometry: geometry,
        tones: colors.blocks[color],
      );
    }

    if (ghost case (:final trayPiece, :final origin)) {
      final tones = colors.blocks[trayPiece.color];
      final clearingBlocks = {
        for (final cell in clearing)
          if (!board.isEmptyAt(cell)) cell,
      };
      if (clearingBlocks.isNotEmpty) {
        paintClayPiece(
          canvas,
          cells: clearingBlocks,
          geometry: geometry,
          tones: tones,
        );
      }
      paintGhostPiece(
        canvas,
        cells: {for (final cell in trayPiece.piece.cells) origin + cell},
        geometry: geometry,
        tones: tones,
      );
    }
  }

  @override
  bool shouldRepaint(BoardPainter oldDelegate) =>
      oldDelegate.board != board ||
      oldDelegate.ghost != ghost ||
      oldDelegate.colors != colors;
}
