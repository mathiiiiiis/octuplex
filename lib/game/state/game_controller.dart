import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:octuplex/game/core/board/board.dart';
import 'package:octuplex/game/core/board/position.dart';
import 'package:octuplex/game/core/rules/line_clear.dart';
import 'package:octuplex/game/core/rules/placement.dart';
import 'package:octuplex/game/core/tray/tray_generator.dart';
import 'package:octuplex/game/core/tray/tray_piece.dart';
import 'package:octuplex/game/state/game_state.dart';
import 'package:octuplex/game/state/random_provider.dart';

final gameControllerProvider = NotifierProvider<GameController, GameState>(
  GameController.new,
);

class GameController extends Notifier<GameState> {
  static const boardSize = 8;

  late TrayGenerator _generator;

  @override
  GameState build() {
    _generator = TrayGenerator(random: ref.watch(randomProvider));
    return GameState(board: Board.empty(boardSize), tray: _generator.deal());
  }

  bool place(int slot, Position origin) {
    final trayPiece = state.tray[slot];
    if (trayPiece == null || !state.board.canPlace(trayPiece.piece, origin)) {
      return false;
    }
    final tray = List<TrayPiece?>.of(state.tray)..[slot] = null;
    final cleared = state.board.place(trayPiece, origin).clearFullLines();
    state = GameState(
      board: cleared.board,
      tray: tray.every((p) => p == null) ? _generator.deal() : tray,
      score: state.score.afterPlacement(
        cellsPlaced: trayPiece.piece.cells.length,
        linesCleared: cleared.lineCount,
      ),
    );
    return true;
  }

  void restart() => ref.invalidateSelf();
}
