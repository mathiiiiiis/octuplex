import 'package:octuplex/game/core/board/block_color.dart';
import 'package:octuplex/theme/colors/block_tones.dart';

final class BlockPalette {
  const BlockPalette({
    required this.coral,
    required this.peach,
    required this.butter,
    required this.mint,
    required this.sky,
    required this.lavender,
    required this.rose,
  });

  final BlockTones coral;
  final BlockTones peach;
  final BlockTones butter;
  final BlockTones mint;
  final BlockTones sky;
  final BlockTones lavender;
  final BlockTones rose;

  BlockTones operator [](BlockColor color) => switch (color) {
    BlockColor.coral => coral,
    BlockColor.peach => peach,
    BlockColor.butter => butter,
    BlockColor.mint => mint,
    BlockColor.sky => sky,
    BlockColor.lavender => lavender,
    BlockColor.rose => rose,
  };

  BlockPalette lerp(BlockPalette other, double t) => BlockPalette(
    coral: coral.lerp(other.coral, t),
    peach: peach.lerp(other.peach, t),
    butter: butter.lerp(other.butter, t),
    mint: mint.lerp(other.mint, t),
    sky: sky.lerp(other.sky, t),
    lavender: lavender.lerp(other.lavender, t),
    rose: rose.lerp(other.rose, t),
  );
}
