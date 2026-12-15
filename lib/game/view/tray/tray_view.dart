import 'package:material_ui/material_ui.dart';

import 'package:octuplex/game/core/tray/tray_piece.dart';
import 'package:octuplex/game/view/board/board_geometry.dart';
import 'package:octuplex/game/view/tray/draggable_tray_piece.dart';

class TrayView extends StatelessWidget {
  const TrayView({
    super.key,
    required this.tray,
    required this.direction,
    required this.boardGeometry,
  });

  final List<TrayPiece?> tray;
  final Axis direction;
  final BoardGeometry Function() boardGeometry;

  @override
  Widget build(BuildContext context) {
    return Flex(
      direction: direction,
      children: [
        for (final (slot, trayPiece) in tray.indexed)
          Expanded(
            child: AspectRatio(
              aspectRatio: 1,
              child: trayPiece == null
                  ? const SizedBox.shrink()
                  : DraggableTrayPiece(
                      slot: slot,
                      trayPiece: trayPiece,
                      boardGeometry: boardGeometry,
                    ),
            ),
          ),
      ],
    );
  }
}
