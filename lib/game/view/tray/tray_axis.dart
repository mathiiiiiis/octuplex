import 'dart:math';

import 'package:material_ui/material_ui.dart';

Axis trayAxisFor(Size area, {required int slots}) {
  final rowSlot = min(area.width / slots, area.height);
  final columnSlot = min(area.width, area.height / slots);
  return rowSlot >= columnSlot ? Axis.horizontal : Axis.vertical;
}
