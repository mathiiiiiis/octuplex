import 'package:material_ui/material_ui.dart';
import 'package:octuplex/theme/colors/block_palette.dart';
import 'package:octuplex/theme/colors/block_tones.dart';
import 'package:octuplex/theme/colors/octuplex_colors.dart';

const darkColors = OctuplexColors(
  background: Color(0xFF1C1A20),
  board: Color(0xFF26232B),
  cell: Color(0xFF322E38),
  textPrimary: Color(0xFFF3EEE8),
  textSecondary: Color(0xFFA59DA9),
  accent: Color(0xFFE8877E),
  blocks: BlockPalette(
    coral: BlockTones(
      light: Color(0xFFEFB0AA),
      base: Color(0xFFE8877E),
      shade: Color(0xFFE45B4F),
      deep: Color(0xFFE13424),
    ),
    peach: BlockTones(
      light: Color(0xFFF1BE9A),
      base: Color(0xFFEDA16B),
      shade: Color(0xFFEC8339),
      deep: Color(0xFFE46A13),
    ),
    butter: BlockTones(
      light: Color(0xFFEED594),
      base: Color(0xFFE9C566),
      shade: Color(0xFFE7B635),
      deep: Color(0xFFD7A217),
    ),
    mint: BlockTones(
      light: Color(0xFFA9D7B6),
      base: Color(0xFF84C997),
      shade: Color(0xFF5CBE77),
      deep: Color(0xFF41AB5E),
    ),
    sky: BlockTones(
      light: Color(0xFF9DCCE2),
      base: Color(0xFF74B8D8),
      shade: Color(0xFF48A5D1),
      deep: Color(0xFF2C90BF),
    ),
    lavender: BlockTones(
      light: Color(0xFFC8BCE8),
      base: Color(0xFFA894DD),
      shade: Color(0xFF8769D5),
      deep: Color(0xFF6943CD),
    ),
    rose: BlockTones(
      light: Color(0xFFE9B1CB),
      base: Color(0xFFE087B0),
      shade: Color(0xFFDA5A95),
      deep: Color(0xFFD4337D),
    ),
  ),
);
