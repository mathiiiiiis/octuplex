import 'package:flutter_test/flutter_test.dart';
import 'package:octuplex/game/core/board/position.dart';
import 'package:octuplex/game/core/pieces/piece.dart';
import 'package:octuplex/game/core/pieces/piece_catalog.dart';

void main() {
  final catalog = PieceCatalog.standard;

  test('has every orientation of every shape exactly once', () {
    expect(catalog.length, 37);
    expect(catalog.toSet().length, catalog.length);
  });

  test('groups the orientations of each shape', () {
    expect(PieceCatalog.shapes, hasLength(13));
    expect(PieceCatalog.shapes.expand((s) => s), catalog);
  });

  test('every piece fits on the smallest planned board', () {
    for (final piece in catalog) {
      expect(piece.width, lessThanOrEqualTo(5), reason: '$piece');
      expect(piece.height, lessThanOrEqualTo(5), reason: '$piece');
    }
  });

  test('every piece is connected', () {
    for (final piece in catalog) {
      final seen = {piece.cells.first};
      final queue = [piece.cells.first];
      while (queue.isNotEmpty) {
        final current = queue.removeLast();
        for (final step in const [
          Position(1, 0),
          Position(-1, 0),
          Position(0, 1),
          Position(0, -1),
        ]) {
          final next = current + step;
          if (piece.cells.contains(next) && seen.add(next)) queue.add(next);
        }
      }
      expect(seen.length, piece.cells.length, reason: '$piece');
    }
  });

  test('includes both orientations of the long bar', () {
    expect(catalog, contains(Piece.fromRows(['#####'])));
    expect(catalog, contains(Piece.fromRows(['#', '#', '#', '#', '#'])));
  });

  test('includes all eight orientations of the L', () {
    expect(
      catalog,
      containsAll([
        Piece.fromRows(['###', '#..']),
        Piece.fromRows(['###', '..#']),
        Piece.fromRows(['#..', '###']),
        Piece.fromRows(['..#', '###']),
        Piece.fromRows(['##', '#.', '#.']),
        Piece.fromRows(['##', '.#', '.']),
        Piece.fromRows(['#.', '#.', '##']),
        Piece.fromRows(['.#', '.#', '##']),
      ]),
    );
  });
}
