import 'package:material_ui/material_ui.dart';

import 'package:octuplex/game/core/tray/tray_piece.dart';
import 'package:octuplex/game/view/tray/tray_piece_painter.dart';

class TrayView extends StatelessWidget {
  const TrayView({super.key, required this.tray, required this.direction});

  final List<TrayPiece?> tray;
  final Axis direction;

  @override
  Widget build(BuildContext context) {
    return Flex(
      direction: direction,
      children: [
        for (final trayPiece in tray)
          Expanded(
            child: AspectRatio(
              aspectRatio: 1,
              child: trayPiece == null
                  ? const SizedBox.shrink()
                  : CustomPaint(painter: TrayPiecePainter(trayPiece)),
            ),
          ),
      ],
    );
  }
}
