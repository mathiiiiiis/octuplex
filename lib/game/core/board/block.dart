import 'package:octuplex/game/core/board/block_color.dart';

final class Block {
  const Block({required this.color, required this.pieceId});

  final BlockColor color;

  //shared by every cell of one placed piece
  final int pieceId;

  @override
  bool operator ==(Object other) =>
      other is Block && other.color == color && other.pieceId == pieceId;

  @override
  int get hashCode => Object.hash(color, pieceId);

  @override
  String toString() => 'Block(${color.name}, $pieceId)';
}
