import 'package:octuplex/game/core/pieces/piece.dart';

abstract final class PieceCatalog {
  static final List<Piece> standard = List.unmodifiable({
    for (final shape in _shapes) ..._orientations(Piece.fromRows(shape)),
  });

  static const _shapes = [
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
