import 'package:material_ui/material_ui.dart';

import 'package:octuplex/game/core/board/position.dart';
import 'package:octuplex/game/view/board/board_geometry.dart';
import 'package:octuplex/game/view/piece/outline/piece_outline.dart';
import 'package:octuplex/theme/colors/block_tones.dart';

const _ghostAlpha = 0.45;

void paintGhostPiece(
  Canvas canvas, {
  required Set<Position> cells,
  required BoardGeometry geometry,
  required BlockTones tones,
}) {
  canvas.drawPath(
    pieceOutline(cells, geometry),
    Paint()..color = tones.base.withValues(alpha: _ghostAlpha),
  );
}
