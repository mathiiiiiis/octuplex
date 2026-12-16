import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:octuplex/app/app.dart';
import 'package:octuplex/theme/typography/font_licenses.dart';

void main() {
  registerFontLicenses();
  runApp(const ProviderScope(child: OctuplexApp()));
}
