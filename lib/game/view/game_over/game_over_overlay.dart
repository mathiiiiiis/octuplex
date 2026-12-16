import 'package:material_ui/material_ui.dart';
import 'package:octuplex/l10n/localizations.dart';
import 'package:octuplex/theme/sizing/spacing.dart';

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
    final theme = Theme.of(context);
    final text = theme.textTheme;
    return Stack(
      children: [
        ModalBarrier(
          dismissible: false,
          color: theme.colorScheme.scrim.withValues(alpha: 0.6),
        ),
        Center(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.large),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: AppSpacing.medium,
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
