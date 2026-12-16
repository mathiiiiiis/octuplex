import 'package:material_ui/material_ui.dart';
import 'package:octuplex/theme/colors/block_palette.dart';
import 'package:octuplex/theme/colors/block_tones.dart';
import 'package:octuplex/theme/colors/octuplex_colors.dart';

const lightColors = OctuplexColors(
  background: Color(0xFFF6F1EA),
  board: Color(0xFFEDE6DC),
  cell: Color(0xFFE2D9CC),
  textPrimary: Color(0xFF2E2A26),
  textSecondary: Color(0xFF7A7066),
  accent: Color(0xFFF28C7C),
  blocks: BlockPalette(
    coral: BlockTones(
      light: Color(0xFFF8D1CD),
      base: Color(0xFFF2A7A0),
      shade: Color(0xFFEF7B70),
      deep: Color(0xFFEC5345),
    ),
    peach: BlockTones(
      light: Color(0xFFFADABF),
      base: Color(0xFFF7BE8F),
      shade: Color(0xFFF7A25C),
      deep: Color(0xFFF7892E),
    ),
    butter: BlockTones(
      light: Color(0xFFF9E8BB),
      base: Color(0xFFF6D88B),
      shade: Color(0xFFF6CA58),
      deep: Color(0xFFF6BD2A),
    ),
    mint: BlockTones(
      light: Color(0xFFCDEBD5),
      base: Color(0xFFA8DDB5),
      shade: Color(0xFF80D294),
      deep: Color(0xFF5CC876),
    ),
    sky: BlockTones(
      light: Color(0xFFC3E2F1),
      base: Color(0xFF99CFE8),
      shade: Color(0xFF6CBDE2),
      deep: Color(0xFF43ACDD),
    ),
    lavender: BlockTones(
      light: Color(0xFFE3DBF5),
      base: Color(0xFFC3B3EA),
      shade: Color(0xFFA288E2),
      deep: Color(0xFF8561DB),
    ),
    rose: BlockTones(
      light: Color(0xFFF6D4E3),
      base: Color(0xFFEFA8C8),
      shade: Color(0xFFEA7AAC),
      deep: Color(0xFFE65094),
    ),
  ),
);
