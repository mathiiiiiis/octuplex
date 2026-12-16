import 'package:material_ui/material_ui.dart';

import 'package:octuplex/game/core/board/position.dart';
import 'package:octuplex/game/view/board/board_geometry.dart';
import 'package:octuplex/game/view/piece/clay/canvas_shadows.dart';
import 'package:octuplex/game/view/piece/outline/piece_outline.dart';

const _glowSigma = 0.12;
const _glowAlpha = 0.8;

void paintClearGlow(
  Canvas canvas, {
  required Set<Position> cells,
  required BoardGeometry geometry,
  required Color color,
}) {
  if (cells.isEmpty) return;
  canvas.drawDropShadow(
    pieceOutline(cells, geometry),
    Offset.zero,
    _glowSigma * geometry.cell,
    color.withValues(alpha: _glowAlpha),
  );
}
