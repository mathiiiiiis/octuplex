import 'package:flutter_test/flutter_test.dart';
import 'package:octuplex/game/core/board/position.dart';
import 'package:octuplex/game/core/pieces/piece.dart';

void main() {
  group('Piece', () {
    test('normalizes cells to start at (0, 0)', () {
      final piece = Piece([const Position(3, 5), const Position(4, 5)]);
      expect(piece.cells, {const Position(0, 0), const Position(1, 0)});
    });

    test('rejects an empty piece', () {
      expect(() => Piece(const []), throwsArgumentError);
    });

    test('fromRows reads # as cells and anything else as empty', () {
      final piece = Piece.fromRows(['#.', '##']);
      expect(piece.cells, {
        const Position(0, 0),
        const Position(0, 1),
        const Position(1, 1),
      });
    });

    test('width and height follow the bounding box', () {
      final piece = Piece.fromRows(['###', '#..']);
      expect(piece.width, 3);
      expect(piece.height, 2);
    });

    test('rotated turns a horizontal bar vertical', () {
      expect(
        Piece.fromRows(['###']).rotated(),
        Piece.fromRows(['#', '#', '#']),
      );
    });

    test('rotating four times gives the same piece', () {
      final piece = Piece.fromRows(['###', '#..']);
      expect(piece.rotated().rotated().rotated().rotated(), piece);
    });

    test('mirrored flips left and right', () {
      expect(
        Piece.fromRows(['##', '#.']).mirrored(),
        Piece.fromRows(['##', '.#']),
      );
    });

    test('equality ignores where the cells came from', () {
      final a = Piece([const Position(2, 2), const Position(2, 3)]);
      final b = Piece.fromRows(['#', '#']);
      expect(a, b);
      expect(a.hashCode, a.hashCode);
    });

    test('toString draws the shape', () {
      expect(Piece.fromRows(['.#', '##']).toString(), '.#/##');
    });
  });
}
