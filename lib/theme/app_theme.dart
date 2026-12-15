import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static const _fontFamily = 'Manrope';

  static ThemeData get light => ThemeData(fontFamily: _fontFamily);
}
