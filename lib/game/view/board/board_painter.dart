import 'package:material_ui/material_ui.dart';

import 'package:octuplex/game/core/board/board.dart';
import 'package:octuplex/game/core/board/position.dart';
import 'package:octuplex/game/view/board/flat_palette.dart';

class BoardPainter extends CustomPainter {
  BoardPainter(this.board);

  final Board board;

  static const _gapRatio = 0.1;
  static const _cornerRatio = 0.2;

  @override
  void paint(Canvas canvas, Size size) {
    final gap = size.shortestSide / board.size * _gapRatio;
    final cell = (size.shortestSide - gap * (board.size + 1)) / board.size;
    final radius = Radius.circular(cell * _cornerRatio);

    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, radius * 2),
      Paint()..color = FlatPalette.board,
    );

    final paint = Paint();
    for (var row = 0; row < board.size; row++) {
      for (var col = 0; col < board.size; col++) {
        final block = board.blockAt(Position(col, row));
        paint.color = block == null
            ? FlatPalette.emptyCell
            : FlatPalette.block(block.color);
        final rect = Rect.fromLTWH(
          gap + col * (cell + gap),
          gap + row * (cell + gap),
          cell,
          cell,
        );
        canvas.drawRRect(RRect.fromRectAndRadius(rect, radius), paint);
      }
    }
  }

  @override
  bool shouldRepaint(BoardPainter oldDelegate) => oldDelegate.board != board;
}
