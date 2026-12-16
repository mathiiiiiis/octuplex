import 'package:material_ui/material_ui.dart';

import 'package:octuplex/game/core/tray/tray_piece.dart';
import 'package:octuplex/game/view/board/board_geometry.dart';
import 'package:octuplex/game/view/piece/piece_painter.dart';
import 'package:octuplex/theme/colors/octuplex_colors.dart';

class PieceView extends StatelessWidget {
  const PieceView({super.key, required this.trayPiece, required this.geometry});

  final TrayPiece trayPiece;
  final BoardGeometry geometry;

  @override
  Widget build(BuildContext context) {
    final piece = trayPiece.piece;
    return CustomPaint(
      size: Size(
        piece.width * geometry.step - geometry.gap,
        piece.height * geometry.step - geometry.gap,
      ),
      painter: PiecePainter(trayPiece, geometry, OctuplexColors.of(context)),
    );
  }
}
