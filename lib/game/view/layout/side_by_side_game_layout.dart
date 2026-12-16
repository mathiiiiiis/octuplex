import 'package:material_ui/material_ui.dart';
import 'package:octuplex/theme/sizing/spacing.dart';

class SideBySideGameLayout extends StatelessWidget {
  const SideBySideGameLayout({
    super.key,
    required this.boardSide,
    required this.score,
    required this.board,
    required this.tray,
  });

  final double boardSide;
  final Widget score;
  final Widget board;
  final Widget tray;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.medium,
      children: [
        SizedBox(
          width: boardSide,
          child: Center(child: board),
        ),
        Expanded(
          child: Column(
            spacing: AppSpacing.small,
            children: [
              score,
              Expanded(child: Center(child: tray)),
            ],
          ),
        ),
      ],
    );
  }
}
