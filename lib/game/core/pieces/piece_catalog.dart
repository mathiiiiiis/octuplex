import 'package:octuplex/game/core/pieces/piece.dart';

abstract final class PieceCatalog {
  static final List<List<Piece>> shapes = List.unmodifiable([
    for (final rows in _shapeRows)
      List<Piece>.unmodifiable(_orientations(Piece.fromRows(rows))),
  ]);

  static final List<Piece> standard = List.unmodifiable(
    shapes.expand((orientations) => orientations),
  );

  static const _shapeRows = [
    ['#'],
    ['##'],
    ['###'],
    ['####'],
    ['#####'],
    ['##', '##'],
    ['###', '###', '###'],
    ['###', '###'],
    ['##', '#.'],
    ['###', '#..'],
    ['###', '.#.'],
    ['.##', '##.'],
    ['###', '#..', '#..'],
  ];

  //players cant rotate
  static Set<Piece> _orientations(Piece piece) {
    final result = <Piece>{};
    for (final start in [piece, piece.mirrored()]) {
      var current = start;
      for (var i = 0; i < 4; i++) {
        result.add(current);
        current = current.rotated();
      }
    }
    return result;
  }
}
