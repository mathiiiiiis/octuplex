import 'package:material_ui/material_ui.dart';

import 'package:octuplex/game/core/tray/tray_piece.dart';
import 'package:octuplex/game/view/board/flat_palette.dart';

class TrayPiecePainter extends CustomPainter {
  TrayPiecePainter(this.trayPiece);

  final TrayPiece trayPiece;

  //longest piece, so all share one scale
  static const _cellsPerSide = 5;
  static const _gapRatio = 0.1;
  static const _cornerRatio = 0.2;

  @override
  void paint(Canvas canvas, Size size) {
    final step = size.shortestSide / _cellsPerSide;
    final gap = step * _gapRatio;
    final cell = step - gap;
    final piece = trayPiece.piece;
    final origin = Offset(
      (size.width - piece.width * step + gap) / 2,
      (size.height - piece.height * step + gap) / 2,
    );
    final paint = Paint()..color = FlatPalette.block(trayPiece.color);
    for (final position in piece.cells) {
      final rect = Rect.fromLTWH(
        origin.dx + position.col * step,
        origin.dy + position.row * step,
        cell,
        cell,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, Radius.circular(cell * _cornerRatio)),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(TrayPiecePainter oldDelegate) =>
      oldDelegate.trayPiece != trayPiece;
}
