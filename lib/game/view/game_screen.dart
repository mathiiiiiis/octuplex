import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:octuplex/game/core/board/position.dart';
import 'package:octuplex/game/core/rules/placement.dart';

import 'package:octuplex/game/state/game_controller.dart';
import 'package:octuplex/game/state/game_state.dart';
import 'package:octuplex/game/view/board/board_geometry.dart';
import 'package:octuplex/game/view/board/board_ghost.dart';
import 'package:octuplex/game/view/board/board_view.dart';
import 'package:octuplex/game/view/game_over/game_over_overlay.dart';
import 'package:octuplex/game/view/layout/game_layout.dart';
import 'package:octuplex/game/view/layout/side_by_side_game_layout.dart';
import 'package:octuplex/game/view/layout/stacked_game_layout.dart';
import 'package:octuplex/game/view/score/score_view.dart';
import 'package:octuplex/game/view/tray/drag_lift.dart';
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

  ({int slot, Position origin})? _hover;

  Position _snapCell(DragTargetDetails<int> details) {
    final geometry = _boardGeometry();
    final piece = ref.read(gameControllerProvider).tray[details.data]!.piece;
    final finger = details.offset + geometry.pieceBottomCenter(piece);
    final lift = DragLift.at(
      fingerY: finger.dy,
      screenBottom: MediaQuery.sizeOf(context).height,
      step: geometry.step,
    );
    final topLeft = _boardBox.globalToLocal(details.offset.translate(0, -lift));
    return geometry.nearestCell(topLeft);
  }

  void _move(DragTargetDetails<int> details) {
    final hover = (slot: details.data, origin: _snapCell(details));
    if (hover != _hover) setState(() => _hover = hover);
  }

  void _clearHover() {
    if (_hover != null) setState(() => _hover = null);
  }

  void _drop(DragTargetDetails<int> details) {
    _clearHover();
    ref
        .read(gameControllerProvider.notifier)
        .place(details.data, _snapCell(details));
  }

  BoardGhost? _ghost(GameState game) {
    final hover = _hover;
    if (hover == null) return null;
    final trayPiece = game.tray[hover.slot];
    if (trayPiece == null) return null;
    if (!game.board.canPlace(trayPiece.piece, hover.origin)) return null;
    return (trayPiece: trayPiece, origin: hover.origin);
  }

  @override
  Widget build(BuildContext context) {
    final game = ref.watch(gameControllerProvider);
    return Scaffold(
      body: Stack(
        children: [
          //finger is below the piece, so drops land anywhere
          DragTarget<int>(
            onMove: _move,
            onLeave: (_) => _clearHover(),
            onAcceptWithDetails: _drop,
            builder: (context, _, _) => SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.medium),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final size = constraints.biggest;
                    final score = ScoreView(score: game.score);
                    final board = BoardView(
                      key: _boardKey,
                      board: game.board,
                      ghost: _ghost(game),
                    );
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
