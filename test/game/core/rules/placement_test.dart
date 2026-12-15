import 'package:flutter_test/flutter_test.dart';
import 'package:octuplex/game/core/board/block.dart';
import 'package:octuplex/game/core/board/block_color.dart';
import 'package:octuplex/game/core/board/board.dart';
import 'package:octuplex/game/core/board/position.dart';
import 'package:octuplex/game/core/pieces/piece.dart';
import 'package:octuplex/game/core/rules/placement.dart';
import 'package:octuplex/game/core/tray/tray_piece.dart';

void main() {
  final bar3 = Piece.fromRows(['###']);
  final corner = Piece.fromRows(['##', '.#']);
  final empty = Board.empty(8);
  const filler = Block(color: BlockColor.sky, pieceId: 99);

  group('canPlace', () {
    test('fits anywhere inside an empty board', () {
      expect(empty.canPlace(bar3, const Position(0, 0)), isTrue);
      expect(empty.canPlace(bar3, const Position(5, 7)), isTrue);
    });

    test('rejects a piece sticking out of the board', () {
      expect(empty.canPlace(bar3, const Position(6, 0)), isFalse);
      expect(empty.canPlace(bar3, const Position(0, 8)), isFalse);
      expect(empty.canPlace(bar3, const Position(-1, 0)), isFalse);
    });

    test('rejects overlapping a filled cell', () {
      final board = empty.withBlocks({const Position(2, 0): filler});
      expect(board.canPlace(bar3, const Position(0, 0)), isFalse);
    });

    test('only checks the cells the piece covers', () {
      final board = empty.withBlocks({const Position(0, 1): filler});
      expect(board.canPlace(corner, const Position(0, 0)), isTrue);
    });
  });

  group('place', () {
    final trayPiece = TrayPiece(
      id: 4,
      piece: Piece.fromRows(['##', '#.']),
      color: BlockColor.mint,
    );

    test('fills the covered cells with the piece colour and id', () {
      final board = empty.place(trayPiece, const Position(2, 3));
      const block = Block(color: BlockColor.mint, pieceId: 4);
      expect(board.blockAt(const Position(2, 3)), block);
      expect(board.blockAt(const Position(3, 3)), block);
      expect(board.blockAt(const Position(2, 4)), block);
      expect(board.isEmptyAt(const Position(3, 4)), isTrue);
    });

    test('leaves the original board untouched', () {
      empty.place(trayPiece, const Position(0, 0));
      expect(empty, Board.empty(8));
    });

    test('throws when the piece does not fit', () {
      expect(
        () => empty.place(trayPiece, const Position(7, 7)),
        throwsStateError,
      );
    });
  });

  group('fitsAnywhere', () {
    Board fullExcept(Set<Position> holes) => Board.empty(8).withBlocks({
      for (var row = 0; row < 8; row++)
        for (var col = 0; col < 8; col++)
          if (!holes.contains(Position(col, row))) Position(col, row): filler,
    });

    test('any piece fits an empty board', () {
      expect(empty.fitsAnywhere(Piece.fromRows(['#####'])), isTrue);
      expect(empty.fitsAnywhere(Piece.fromRows(['###', '###', '###'])), isTrue);
    });

    test('finds a single matching hole', () {
      final board = fullExcept({
        const Position(6, 7),
        const Position(7, 7),
      }); //67 holy shit, fml
      expect(board.fitsAnywhere(Piece.fromRows(['##'])), isTrue);
    });

    test('fails when no hole is big enough', () {
      final board = fullExcept({
        const Position(6, 7),
        const Position(7, 7),
      }); //67 holy shit, fml
      expect(board.fitsAnywhere(bar3), isFalse);
      expect(board.fitsAnywhere(Piece.fromRows(['#', '#'])), isFalse);
    });

    test('fails on a full board', () {
      expect(fullExcept({}).fitsAnywhere(Piece.fromRows(['#'])), isFalse);
    });
  });
}
