import 'package:material_ui/material_ui.dart';
import 'package:octuplex/theme/colors/block_palette.dart';

final class OctuplexColors extends ThemeExtension<OctuplexColors> {
  const OctuplexColors({
    required this.background,
    required this.board,
    required this.cell,
    required this.textPrimary,
    required this.textSecondary,
    required this.accent,
    required this.blocks,
  });

  final Color background;
  final Color board;
  final Color cell;
  final Color textPrimary;
  final Color textSecondary;
  final Color accent;
  final BlockPalette blocks;

  static OctuplexColors of(BuildContext context) =>
      Theme.of(context).extension<OctuplexColors>()!;

  @override
  OctuplexColors copyWith({
    Color? background,
    Color? board,
    Color? cell,
    Color? textPrimary,
    Color? textSecondary,
    Color? accent,
    BlockPalette? blocks,
  }) => OctuplexColors(
    background: background ?? this.background,
    board: board ?? this.board,
    cell: cell ?? this.cell,
    textPrimary: textPrimary ?? this.textPrimary,
    textSecondary: textSecondary ?? this.textSecondary,
    accent: accent ?? this.accent,
    blocks: blocks ?? this.blocks,
  );

  @override
  OctuplexColors lerp(OctuplexColors? other, double t) {
    if (other == null) return this;
    return OctuplexColors(
      background: Color.lerp(background, other.background, t)!,
      board: Color.lerp(board, other.board, t)!,
      cell: Color.lerp(cell, other.cell, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      blocks: blocks.lerp(other.blocks, t),
    );
  }
}
