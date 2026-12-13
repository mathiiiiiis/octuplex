import 'package:material_ui/material_ui.dart';

import 'package:octuplex/l10n/localizations.dart';

class OctuplexApp extends StatelessWidget {
  const OctuplexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(),
    );
  }
}
