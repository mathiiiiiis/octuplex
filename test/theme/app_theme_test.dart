import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:octuplex/theme/app_theme.dart';
import 'package:octuplex/theme/colors/dark_colors.dart';
import 'package:octuplex/theme/colors/light_colors.dart';
import 'package:octuplex/theme/colors/octuplex_colors.dart';

void main() {
  test('light theme carries the light colours', () {
    final theme = AppTheme.light;
    expect(theme.brightness, Brightness.light);
    expect(theme.extension<OctuplexColors>(), same(lightColors));
  });

  test('dark theme carries the dark colours', () {
    final theme = AppTheme.dark;
    expect(theme.brightness, Brightness.dark);
    expect(theme.extension<OctuplexColors>(), same(darkColors));
  });

  test('lerp hits both ends', () {
    final start = lightColors.lerp(darkColors, 0);
    final end = lightColors.lerp(darkColors, 1);
    expect(start.blocks.coral.deep, lightColors.blocks.coral.deep);
    expect(end.background, darkColors.background);
  });
}
