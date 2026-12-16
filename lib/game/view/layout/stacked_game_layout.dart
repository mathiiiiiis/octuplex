import 'package:material_ui/material_ui.dart';
import 'package:octuplex/theme/sizing/spacing.dart';

class StackedGameLayout extends StatelessWidget {
  const StackedGameLayout({
    super.key,
    required this.score,
    required this.board,
    required this.tray,
  });

  final Widget score;
  final Widget board;
  final Widget tray;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppSpacing.medium,
      children: [
        Expanded(
          flex: 3,
          child: Column(
            spacing: AppSpacing.small,
            children: [
              score,
              Expanded(child: Center(child: board)),
            ],
          ),
        ),
        Expanded(child: Center(child: tray)),
      ],
    );
  }
}
