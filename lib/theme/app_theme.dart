import 'package:material_ui/material_ui.dart';

import 'package:octuplex/theme/colors/dark_colors.dart';
import 'package:octuplex/theme/colors/light_colors.dart';
import 'package:octuplex/theme/colors/octuplex_colors.dart';
import 'package:octuplex/theme/typography/fonts.dart';

abstract final class AppTheme {
  static ThemeData get light => _build(lightColors, Brightness.light);
  static ThemeData get dark => _build(darkColors, Brightness.dark);

  static ThemeData _build(OctuplexColors colors, Brightness brightness) =>
      ThemeData(
        fontFamily: AppFonts.family,
        colorScheme: ColorScheme.fromSeed(
          seedColor: colors.accent,
          brightness: brightness,
          primary: colors.accent,
          surface: colors.background,
          onSurface: colors.textPrimary,
          onSurfaceVariant: colors.textSecondary,
        ),
        scaffoldBackgroundColor: colors.background,
        extensions: [colors],
      );
}
