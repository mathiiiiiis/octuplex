import 'package:octuplex/game/core/board/board.dart';
import 'package:octuplex/game/core/rules/placement.dart';
import 'package:octuplex/game/core/rules/score.dart';
import 'package:octuplex/game/core/tray/tray_piece.dart';

final class GameState {
  const GameState({
    required this.board,
    required this.tray,
    this.score = const Score(),
  });

  final Board board;

  //null once placed, until the refill
  final List<TrayPiece?> tray;

  final Score score;

  bool get isGameOver =>
      tray.nonNulls.every((trayPiece) => !board.fitsAnywhere(trayPiece.piece));
}
