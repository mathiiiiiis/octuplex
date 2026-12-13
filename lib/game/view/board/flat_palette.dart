import 'package:material_ui/material_ui.dart';
import 'package:octuplex/game/core/board/block_color.dart';

abstract final class FlatPalette {
  static const background = Color(0xFFF6F1EA);
  static const board = Color(0xFFEDE6DC);
  static const emptyCell = Color(0xFFE2D9CC);

  static Color block(BlockColor color) => switch (color) {
    BlockColor.coral => const Color(0xFFF2A7A0),
    BlockColor.peach => const Color(0xFFF7BE8F),
    BlockColor.butter => const Color(0xFFF6D88B),
    BlockColor.mint => const Color(0xFFA8DDB5),
    BlockColor.sky => const Color(0xFF99CFE8),
    BlockColor.lavender => const Color(0xFFC3B3EA),
    BlockColor.rose => const Color(0xFFEFA8C8),
  };
}
