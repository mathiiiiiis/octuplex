import 'package:material_ui/material_ui.dart';
import 'package:octuplex/l10n/localizations.dart';

class GameOverOverlay extends StatelessWidget {
  const GameOverOverlay({
    super.key,
    required this.points,
    required this.onPlayAgain,
  });

  final int points;
  final VoidCallback onPlayAgain;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    return Stack(
      children: [
        const ModalBarrier(dismissible: false, color: Color(0x99000000)),
        Center(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 16,
                children: [
                  Text(l10n.gameOverTitle, style: text.headlineMedium),
                  Text(l10n.gameOverScore(points), style: text.titleLarge),
                  FilledButton(
                    onPressed: onPlayAgain,
                    child: Text(l10n.playAgain),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
