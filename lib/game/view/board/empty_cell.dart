import 'package:material_ui/material_ui.dart';
import 'package:octuplex/game/view/piece/clay/canvas_shadows.dart';

const _insetOffset = 0.05;
const _insetSigma = 0.033;
const _insetColor = Color(0x14000000);

void paintEmptyCell(
  Canvas canvas, {
  required Rect rect,
  required Radius corner,
  required Color color,
}) {
  final cell = Path()..addRRect(RRect.fromRectAndRadius(rect, corner));
  canvas.drawPath(cell, Paint()..color = color);
  canvas.drawInnerShadow(
    cell,
    Offset(0, _insetOffset * rect.height),
    _insetSigma * rect.height,
    _insetColor,
  );
}
