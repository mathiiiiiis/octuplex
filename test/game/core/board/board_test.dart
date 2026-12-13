import 'package:flutter_test/flutter_test.dart';
import 'package:octuplex/game/core/board/block.dart';
import 'package:octuplex/game/core/board/block_color.dart';
import 'package:octuplex/game/core/board/board.dart';
import 'package:octuplex/game/core/board/position.dart';

void main() {
  const coral = Block(color: BlockColor.coral, pieceId: 1);
  const sky = Block(color: BlockColor.sky, pieceId: 2);

  group('Board.empty', () {
    test('has every cell empty', () {
      final board = Board.empty(8);
      for (var row = 0; row < 8; row++) {
        for (var col = 0; col < 8; col++) {
          expect(board.isEmptyAt(Position(col, row)), isTrue);
        }
      }
    });

    test('supports other size', () {
      final board = Board.empty(4);
      expect(board.contains(const Position(3, 3)), isTrue);
      expect(board.contains(const Position(4, 0)), isFalse);
    });
  });

  group('contains', () {
    final board = Board.empty(8);

    test('accepts corners', () {
      expect(board.contains(const Position(0, 0)), isTrue);
      expect(board.contains(const Position(7, 7)), isTrue);
    });

    test('rejects positions outside the grid', () {
      expect(board.contains(const Position(-1, 0)), isFalse);
      expect(board.contains(const Position(0, -1)), isFalse);
      expect(board.contains(const Position(8, 0)), isFalse);
      expect(board.contains(const Position(0, 8)), isFalse);
    });
  });

  group('withBlocks', () {
    test('fills the given cells and nothing else', () {
      final board = Board.empty(8)
          .withBlocks({const Position(2, 3): coral, const Position(7, 0): sky});
      expect(board.blockAt(const Position(2, 3)), coral);
      expect(board.blockAt(const Position(7, 0)), sky);
      expect(board.isEmptyAt(const Position(3, 2)), isTrue);
    });

    test('leaves the original board untouched', () {
      final original = Board.empty(8);
      original.withBlocks({const Position(0, 0): coral});
      expect(original.isEmptyAt(const Position(0, 0)), isTrue);
    });

    test('throws for positions outside the grid', () {
      expect(
        () => Board.empty(8).withBlocks({const Position(8, 0): coral}),
        throwsRangeError,
      );
    });
  });

  group('withoutBlocks', () {
    test('empties the given cells', () {
      final board = Board.empty(8)
          .withBlocks({
            const Position(1, 1): coral,
            const Position(2, 1): coral,
          })
          .withoutBlocks([const Position(1, 1)]);
      expect(board.isEmptyAt(const Position(1, 1)), isTrue);
      expect(board.blockAt(const Position(2, 1)), coral);
    });
  });

  group('equality', () {
    test('boards with the same blocks are equal', () {
      final a = Board.empty(8).withBlocks({const Position(4, 4): coral});
      final b = Board.empty(8).withBlocks({const Position(4, 4): coral});
      expect(a, b);
      expect(a.hashCode, b.hashCode);
    });

    test('a different piece id makes boards differ', () {
      final a = Board.empty(8).withBlocks({const Position(4, 4): coral});
      final b = Board.empty(8).withBlocks({
        const Position(4, 4): const Block(color: BlockColor.coral, pieceId: 9),
      });
      expect(a, isNot(b));
    });

    test('different sizes are never equal', () {
      expect(Board.empty(8), isNot(Board.empty(4)));
    });
  });
}
