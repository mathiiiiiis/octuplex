import 'dart:math';

import 'package:octuplex/game/core/board/block_color.dart';
import 'package:octuplex/game/core/pieces/piece.dart';
import 'package:octuplex/game/core/pieces/piece_catalog.dart';
import 'package:octuplex/game/core/tray/tray_piece.dart';

final class TrayGenerator {
  TrayGenerator({Random? random, List<List<Piece>>? shapes})
    : _random = random ?? Random(),
      _shapes = shapes ?? PieceCatalog.shapes;

  static const traySize = 3;

  static const _weightBySize = {1: 2, 2: 3, 3: 3, 4: 3, 5: 2, 6: 1, 9: 1};

  final Random _random;
  final List<List<Piece>> _shapes;
  var _nextId = 0;

  List<TrayPiece> deal() {
    final colors = List.of(BlockColor.values)..shuffle(_random);
    return [
      for (var i = 0; i < traySize; i++)
        TrayPiece(id: _nextId++, piece: _pickPiece(), color: colors[i]),
    ];
  }

  //per shape, not per orientation
  Piece _pickPiece() {
    final weights = [
      for (final orientations in _shapes)
        _weightBySize[orientations.first.cells.length] ?? 1,
    ];
    var roll = _random.nextInt(weights.reduce((a, b) => a + b));
    for (var i = 0; i < _shapes.length; i++) {
      roll -= weights[i];
      if (roll < 0) {
        final orientations = _shapes[i];
        return orientations[_random.nextInt(orientations.length)];
      }
    }
    throw StateError('unreachable');
  }
}
