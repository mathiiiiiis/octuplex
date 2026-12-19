import 'package:material_ui/material_ui.dart';

import 'package:octuplex/game/core/board/position.dart';
import 'package:octuplex/game/view/board/board_geometry.dart';
import 'package:octuplex/game/view/painting/canvas_shadows.dart';
import 'package:octuplex/game/view/piece/clay/piece_parts.dart';
import 'package:octuplex/game/view/piece/outline/piece_outline.dart';
import 'package:octuplex/theme/colors/block_tones.dart';

const _dropShadowOffset = 0.096;
const _dropShadowSigma = 0.077;
const _shadeOffset = 0.135;
const _shadeSigma = 0.096;
const _highlightOffset = 0.096;
const _highlightSigma = 0.058;
const _sheenInset = Offset(0.18, 0.16);
const _sheenSize = Size(0.38, 0.2);
const _sheenSigma = 0.029;

const _dropShadowColor = Color(0x29000000);
const _highlightColor = Color(0x99FFFFFF);
const _sheenColor = Color(0x80FFFFFF);

void paintClayPiece(
  Canvas canvas, {
  required Set<Position> cells,
  required BoardGeometry geometry,
  required BlockTones tones,
}) {
  final cell = geometry.cell;
  final outline = pieceOutline(cells, geometry);

  canvas.drawDropShadow(
    outline,
    Offset(0, _dropShadowOffset * cell),
    _dropShadowSigma * cell,
    _dropShadowColor,
  );
  canvas.drawPath(outline, Paint()..color = tones.base);
  canvas.drawInnerShadow(
    outline,
    Offset(0, -_shadeOffset * cell),
    _shadeSigma * cell,
    tones.deep,
  );
  canvas.drawInnerShadow(
    outline,
    Offset(0, _highlightOffset * cell),
    _highlightSigma * cell,
    _highlightColor,
  );

  final sheenPaint = Paint()
    ..color = _sheenColor
    ..maskFilter = MaskFilter.blur(BlurStyle.normal, _sheenSigma * cell);
  for (final part in pieceParts(cells)) {
    final sheenCell = geometry.cellRect(_topLeftCell(part));
    canvas.drawOval(
      (sheenCell.topLeft + _sheenInset * cell) &
          Size(_sheenSize.width * cell, _sheenSize.height * cell),
      sheenPaint,
    );
  }
}

Position _topLeftCell(Set<Position> cells) => cells.reduce(
  (a, b) => b.row < a.row || (b.row == a.row && b.col < a.col) ? b : a,
);
