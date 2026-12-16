import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:octuplex/game/state/game_controller.dart';
import 'package:octuplex/game/view/board/board_geometry.dart';
import 'package:octuplex/game/view/board/board_view.dart';
import 'package:octuplex/game/view/game_over/game_over_overlay.dart';
import 'package:octuplex/game/view/layout/game_layout.dart';
import 'package:octuplex/game/view/layout/side_by_side_game_layout.dart';
import 'package:octuplex/game/view/layout/stacked_game_layout.dart';
import 'package:octuplex/game/view/score/score_view.dart';
import 'package:octuplex/game/view/tray/tray_view.dart';
import 'package:octuplex/theme/sizing/spacing.dart';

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
      body: Stack(
        children: [
          SafeArea(
            //finger is below the piece, so drops land anywhere
            child: DragTarget<int>(
              onAcceptWithDetails: _drop,
              builder: (context, _, _) => Padding(
                padding: const EdgeInsets.all(AppSpacing.medium),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final size = constraints.biggest;
                    final score = ScoreView(score: game.score);
                    final board = BoardView(key: _boardKey, board: game.board);
                    final tray = TrayView(
                      tray: game.tray,
                      boardGeometry: _boardGeometry,
                    );
                    if (GameLayout.isSideBySide(size)) {
                      return SideBySideGameLayout(
                        boardSide: GameLayout.sideBoardSide(size),
                        score: score,
                        board: board,
                        tray: tray,
                      );
                    }
                    return StackedGameLayout(
                      score: score,
                      board: board,
                      tray: tray,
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
