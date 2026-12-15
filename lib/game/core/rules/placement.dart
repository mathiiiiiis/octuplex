import 'package:octuplex/game/core/board/block.dart';
import 'package:octuplex/game/core/board/board.dart';
import 'package:octuplex/game/core/board/position.dart';
import 'package:octuplex/game/core/pieces/piece.dart';
import 'package:octuplex/game/core/tray/tray_piece.dart';

extension Placement on Board {
  bool canPlace(Piece piece, Position origin) => piece.cells.every((cell) {
    final target = origin + cell;
    return contains(target) && isEmptyAt(target);
  });

  bool fitsAnywhere(Piece piece) {
    for (var row = 0; row <= size - piece.height; row++) {
      for (var col = 0; col <= size - piece.width; col++) {
        if (canPlace(piece, Position(col, row))) return true;
      }
    }
    return false;
  }

  Board place(TrayPiece trayPiece, Position origin) {
    if (!canPlace(trayPiece.piece, origin)) {
      throw StateError('${trayPiece.piece} does not fit at $origin');
    }
    final block = Block(color: trayPiece.color, pieceId: trayPiece.id);
    return withBlocks({
      for (final cell in trayPiece.piece.cells) origin + cell: block,
    });
  }
}
