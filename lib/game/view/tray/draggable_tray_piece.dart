import 'package:material_ui/material_ui.dart';

import 'package:octuplex/game/core/tray/tray_piece.dart';
import 'package:octuplex/game/view/board/board_geometry.dart';
import 'package:octuplex/game/view/piece/piece_view.dart';
import 'package:octuplex/game/view/tray/drag_lift.dart';
import 'package:octuplex/game/view/tray/tray_slot.dart';

class DraggableTrayPiece extends StatefulWidget {
  const DraggableTrayPiece({
    super.key,
    required this.slot,
    required this.trayPiece,
    required this.boardGeometry,
  });

  final int slot;
  final TrayPiece trayPiece;
  final BoardGeometry Function() boardGeometry;

  @override
  State<DraggableTrayPiece> createState() => _DraggableTrayPieceState();
}

class _DraggableTrayPieceState extends State<DraggableTrayPiece> {
  final _lift = ValueNotifier(0.0);

  @override
  void dispose() {
    _lift.dispose();
    super.dispose();
  }

  void _updateLift(Offset finger) {
    _lift.value = DragLift.at(
      fingerY: finger.dy,
      screenBottom: MediaQuery.sizeOf(context).height,
      step: widget.boardGeometry().step,
    );
  }

  Offset _anchor(Draggable<Object> _, BuildContext _, Offset finger) {
    _updateLift(finger);
    return widget.boardGeometry().pieceBottomCenter(widget.trayPiece.piece);
  }

  @override
  Widget build(BuildContext context) {
    return Draggable<int>(
      data: widget.slot,
      hitTestBehavior: HitTestBehavior.opaque,
      dragAnchorStrategy: _anchor,
      onDragUpdate: (details) => _updateLift(details.globalPosition),
      //board size isnt known during build
      feedback: Builder(
        builder: (_) => ValueListenableBuilder(
          valueListenable: _lift,
          builder: (_, lift, child) =>
              Transform.translate(offset: Offset(0, -lift), child: child),
          child: PieceView(
            trayPiece: widget.trayPiece,
            geometry: widget.boardGeometry(),
          ),
        ),
      ),
      childWhenDragging: const SizedBox.expand(),
      child: TraySlot(trayPiece: widget.trayPiece),
    );
  }
}
