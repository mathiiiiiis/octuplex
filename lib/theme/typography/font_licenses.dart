import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:octuplex/theme/typography/fonts.dart';

void registerFontLicenses() {
  LicenseRegistry.addLicense(() async* {
    final license = await rootBundle.loadString('assets/fonts/manrope/OFL.txt');
    yield LicenseEntryWithLineBreaks([AppFonts.family], license);
  });
}
