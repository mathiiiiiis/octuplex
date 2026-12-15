import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:octuplex/game/state/game_controller.dart';
import 'package:octuplex/game/view/board/board_geometry.dart';
import 'package:octuplex/game/view/board/board_view.dart';
import 'package:octuplex/game/view/board/flat_palette.dart';
import 'package:octuplex/game/view/game_over/game_over_overlay.dart';
import 'package:octuplex/game/view/score/score_view.dart';
import 'package:octuplex/game/view/tray/tray_view.dart';

class GameScreen extends ConsumerStatefulWidget {
  const GameScreen({super.key});

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends ConsumerState<GameScreen> {
  final _boardKey = GlobalKey();

  RenderBox get _boardBox =>
      _boardKey.currentContext!.findRenderObject()! as RenderBox;

  BoardGeometry _boardGeometry() => BoardGeometry(
    side: _boardBox.size.shortestSide,
    cells: ref.read(gameControllerProvider).board.size,
  );

  void _drop(DragTargetDetails<int> details) {
    final topLeft = _boardBox.globalToLocal(details.offset);
    ref
        .read(gameControllerProvider.notifier)
        .place(details.data, _boardGeometry().nearestCell(topLeft));
  }

  @override
  Widget build(BuildContext context) {
    final game = ref.watch(gameControllerProvider);
    return Scaffold(
      backgroundColor: FlatPalette.background,
      body: Stack(
        children: [
          SafeArea(
            //finger is below the piece, so drops land anywhere
            child: DragTarget<int>(
              onAcceptWithDetails: _drop,
              builder: (context, _, _) => Padding(
                padding: const EdgeInsets.all(16),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final landscape =
                        constraints.maxWidth > constraints.maxHeight;
                    return Flex(
                      direction: landscape ? Axis.horizontal : Axis.vertical,
                      spacing: 16,
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            spacing: 8,
                            children: [
                              ScoreView(score: game.score),
                              Expanded(
                                child: Center(
                                  child: BoardView(
                                    key: _boardKey,
                                    board: game.board,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Center(
                            child: TrayView(
                              tray: game.tray,
                              direction: landscape
                                  ? Axis.vertical
                                  : Axis.horizontal,
                              boardGeometry: _boardGeometry,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          if (game.isGameOver)
            GameOverOverlay(
              points: game.score.points,
              onPlayAgain: ref.read(gameControllerProvider.notifier).restart,
            ),
        ],
      ),
    );
  }
}
