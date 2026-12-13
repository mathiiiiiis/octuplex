import 'package:octuplex/game/core/board/block_color.dart';
import 'package:octuplex/game/core/pieces/piece.dart';

final class TrayPiece {
  const TrayPiece({required this.id, required this.piece, required this.color});

  final int id;
  final Piece piece;
  final BlockColor color;

  @override
  bool operator ==(Object other) =>
      other is TrayPiece &&
      other.id == id &&
      other.piece == piece &&
      other.color == color;

  @override
  int get hashCode => Object.hash(id, piece, color);

  @override
  String toString() => 'TrayPiece($id, $piece, ${color.name})';
}
