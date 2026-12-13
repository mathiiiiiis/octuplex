import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:octuplex/game/state/game_controller.dart';
import 'package:octuplex/game/view/board/board_view.dart';
import 'package:octuplex/game/view/board/flat_palette.dart';
import 'package:octuplex/game/view/tray/tray_view.dart';

class GameScreen extends ConsumerWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final game = ref.watch(gameControllerProvider);
    return Scaffold(
      backgroundColor: FlatPalette.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final landscape = constraints.maxWidth > constraints.maxHeight;
              return Flex(
                direction: landscape ? Axis.horizontal : Axis.vertical,
                spacing: 16,
                children: [
                  Expanded(
                    flex: 3,
                    child: Center(child: BoardView(board: game.board)),
                  ),
                  Expanded(
                    child: Center(
                      child: TrayView(
                        tray: game.tray,
                        direction: landscape ? Axis.vertical : Axis.horizontal,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
