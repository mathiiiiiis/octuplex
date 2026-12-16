import 'package:material_ui/material_ui.dart';

final class BlockTones {
  const BlockTones({
    required this.light,
    required this.base,
    required this.shade,
    required this.deep,
  });

  final Color light;
  final Color base;
  final Color shade;
  final Color deep;

  BlockTones lerp(BlockTones other, double t) => BlockTones(
    light: Color.lerp(light, other.light, t)!,
    base: Color.lerp(base, other.base, t)!,
    shade: Color.lerp(shade, other.shade, t)!,
    deep: Color.lerp(deep, other.deep, t)!,
  );
}
