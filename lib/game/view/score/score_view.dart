import 'package:material_ui/material_ui.dart';
import 'package:octuplex/game/core/rules/score.dart';
import 'package:octuplex/l10n/localizations.dart';

class ScoreView extends StatelessWidget {
  const ScoreView({super.key, required this.score});

  final Score score;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('${score.points}', style: text.displaySmall),
        Text(
          score.combo >= 2
              ? AppLocalizations.of(context).comboLabel(score.combo)
              : '',
          style: text.titleMedium,
        ),
      ],
    );
  }
}
