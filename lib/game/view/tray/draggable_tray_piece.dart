import 'package:material_ui/material_ui.dart';

import 'package:octuplex/game/core/tray/tray_piece.dart';
import 'package:octuplex/game/view/board/board_geometry.dart';
import 'package:octuplex/game/view/piece/piece_view.dart';
import 'package:octuplex/game/view/tray/tray_slot.dart';

class DraggableTrayPiece extends StatelessWidget {
  const DraggableTrayPiece({
    super.key,
    required this.slot,
    required this.trayPiece,
    required this.boardGeometry,
  });

  final int slot;
  final TrayPiece trayPiece;
  final BoardGeometry Function() boardGeometry;

  //keeps the piece visible above the finger
  static const _liftInCells = 0.8;

  Offset _anchor(Draggable<Object> _, BuildContext _, Offset _) {
    final geometry = boardGeometry();
    final piece = trayPiece.piece;
    return Offset(
      (piece.width * geometry.step - geometry.gap) / 2,
      piece.height * geometry.step -
          geometry.gap +
          geometry.step * _liftInCells,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Draggable<int>(
      data: slot,
      hitTestBehavior: HitTestBehavior.opaque,
      dragAnchorStrategy: _anchor,
      //board size isnt known during build
      feedback: Builder(
        builder: (_) =>
            PieceView(trayPiece: trayPiece, geometry: boardGeometry()),
      ),
      childWhenDragging: const SizedBox.expand(),
      child: TraySlot(trayPiece: trayPiece),
    );
  }
}
