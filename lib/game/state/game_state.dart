import 'package:octuplex/game/core/board/board.dart';
import 'package:octuplex/game/core/tray/tray_piece.dart';

final class GameState {
  const GameState({required this.board, required this.tray});

  final Board board;

  //null once placed, until the refill
  final List<TrayPiece?> tray;
}
