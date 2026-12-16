abstract final class DragLift {
  static const _fullInCells = 0.8;
  static const _fadeZoneInLifts = 2;

  static double at({
    required double fingerY,
    required double screenBottom,
    required double step,
  }) {
    final full = step * _fullInCells;
    final room = screenBottom - fingerY;
    return full * (room / (full * _fadeZoneInLifts)).clamp(0.0, 1.0);
  }
}
