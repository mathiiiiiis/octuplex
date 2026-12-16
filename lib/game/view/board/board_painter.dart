import 'package:material_ui/material_ui.dart';
import 'package:octuplex/game/core/board/block_color.dart';

import 'package:octuplex/game/core/board/board.dart';
import 'package:octuplex/game/core/board/position.dart';
import 'package:octuplex/game/view/board/board_geometry.dart';
import 'package:octuplex/game/view/piece/clay/clay_piece.dart';
import 'package:octuplex/theme/colors/octuplex_colors.dart';

class BoardPainter extends CustomPainter {
  BoardPainter(this.board, this.colors);

  final Board board;
  final OctuplexColors colors;

  @override
  void paint(Canvas canvas, Size size) {
    final geometry = BoardGeometry(side: size.shortestSide, cells: board.size);

    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, geometry.cornerRadius * 2),
      Paint()..color = colors.board,
    );

    final emptyPaint = Paint()..color = colors.cell;
    final pieces = <int, ({BlockColor color, Set<Position> cells})>{};
    for (var row = 0; row < board.size; row++) {
      for (var col = 0; col < board.size; col++) {
        final position = Position(col, row);
        final block = board.blockAt(position);
        if (block == null) {
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              geometry.cellRect(position),
              geometry.cornerRadius,
            ),
            emptyPaint,
          );
          continue;
        }
        pieces
            .putIfAbsent(block.pieceId, () => (color: block.color, cells: {}))
            .cells
            .add(position);
      }
    }

    for (final (:color, :cells) in pieces.values) {
      paintClayPiece(
        canvas,
        cells: cells,
        geometry: geometry,
        tones: colors.blocks[color],
      );
    }
  }

  @override
  bool shouldRepaint(BoardPainter oldDelegate) =>
      oldDelegate.board != board || oldDelegate.colors != colors;
}
