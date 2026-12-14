import 'package:material_ui/material_ui.dart';

import 'package:octuplex/game/core/tray/tray_piece.dart';
import 'package:octuplex/game/view/board/board_geometry.dart';
import 'package:octuplex/game/view/piece/piece_view.dart';

class TraySlot extends StatelessWidget {
  const TraySlot({super.key, required this.trayPiece});

  final TrayPiece trayPiece;

  //longest piece, so all share one scale
  static const _cellsPerSide = 5;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => Center(
        child: PieceView(
          trayPiece: trayPiece,
          geometry: BoardGeometry(
            side: constraints.biggest.shortestSide,
            cells: _cellsPerSide,
          ),
        ),
      ),
    );
  }
}
