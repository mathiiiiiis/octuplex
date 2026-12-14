import 'package:material_ui/material_ui.dart';

import 'package:octuplex/game/core/board/board.dart';
import 'package:octuplex/game/core/board/position.dart';
import 'package:octuplex/game/view/board/board_geometry.dart';
import 'package:octuplex/game/view/board/flat_palette.dart';

class BoardPainter extends CustomPainter {
  BoardPainter(this.board);

  final Board board;

  @override
  void paint(Canvas canvas, Size size) {
    final geometry = BoardGeometry(side: size.shortestSide, cells: board.size);

    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, geometry.cornerRadius * 2),
      Paint()..color = FlatPalette.board,
    );

    final paint = Paint();
    for (var row = 0; row < board.size; row++) {
      for (var col = 0; col < board.size; col++) {
        final position = Position(col, row);
        final block = board.blockAt(position);
        paint.color = block == null
            ? FlatPalette.emptyCell
            : FlatPalette.block(block.color);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            geometry.cellRect(position),
            geometry.cornerRadius,
          ),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(BoardPainter oldDelegate) => oldDelegate.board != board;
}
