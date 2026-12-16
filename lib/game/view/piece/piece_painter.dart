import 'package:material_ui/material_ui.dart';

import 'package:octuplex/game/core/tray/tray_piece.dart';
import 'package:octuplex/game/view/board/board_geometry.dart';
import 'package:octuplex/theme/colors/octuplex_colors.dart';

class PiecePainter extends CustomPainter {
  PiecePainter(this.trayPiece, this.geometry, this.colors);

  final TrayPiece trayPiece;
  final BoardGeometry geometry;
  final OctuplexColors colors;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = colors.blocks[trayPiece.color].base;
    final origin = Offset(-geometry.gap, -geometry.gap);
    for (final position in trayPiece.piece.cells) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          geometry.cellRect(position).shift(origin),
          geometry.cornerRadius,
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(PiecePainter oldDelegate) =>
      oldDelegate.trayPiece != trayPiece ||
      oldDelegate.geometry != geometry ||
      oldDelegate.colors != colors;
}
