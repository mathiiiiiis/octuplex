import 'package:material_ui/material_ui.dart';

extension CanvasShadows on Canvas {
  void drawDropShadow(Path path, Offset offset, double sigma, Color color) {
    drawPath(
      path.shift(offset),
      Paint()
        ..color = color
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, sigma),
    );
  }

  void drawInnerShadow(Path path, Offset offset, double sigma, Color color) {
    final outside = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(path.getBounds().inflate(sigma * 3 + offset.distance))
      ..addPath(path.shift(offset), Offset.zero);
    save();
    clipPath(path);
    drawPath(
      outside,
      Paint()
        ..color = color
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, sigma),
    );
    restore();
  }
}
