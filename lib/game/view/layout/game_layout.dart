import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:octuplex/theme/sizing/spacing.dart';

abstract final class GameLayout {
  static const _maxBoardShare = 0.6;

  static bool isSideBySide(Size size) => size.width > size.height;

  static double sideBoardSide(Size size) =>
      min(size.height, (size.width - AppSpacing.medium) * _maxBoardShare);
}
