import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:octuplex/game/core/pieces/piece.dart';
import 'package:octuplex/game/core/pieces/piece_catalog.dart';
import 'package:octuplex/game/core/tray/tray_generator.dart';

void main() {
  test('deals three catalog pieces', () {
    final tray = TrayGenerator(random: Random(1)).deal();
    expect(tray, hasLength(3));
    for (final dealt in tray) {
      expect(PieceCatalog.standard, contains(dealt.piece));
    }
  });

  test('the same seed deals the same trays', () {
    final a = TrayGenerator(random: Random(42));
    final b = TrayGenerator(random: Random(42));
    for (var i = 0; i < 20; i++) {
      expect(a.deal(), b.deal());
    }
  });

  test('ids keep counting up across deals', () {
    final generator = TrayGenerator(random: Random(3));
    final ids = [
      for (var i = 0; i < 5; i++) ...generator.deal().map((p) => p.id),
    ];
    expect(ids, List.generate(15, (i) => i));
  });

  test('pieces in one tray never share a colour', () {
    final generator = TrayGenerator(random: Random(7));
    for (var i = 0; i < 500; i++) {
      final colors = generator.deal().map((p) => p.color).toSet();
      expect(colors, hasLength(3));
    }
  });

  group('distribution', () {
    final counts = <Piece, int>{};
    final generator = TrayGenerator(random: Random(2026));
    for (var i = 0; i < 20000; i++) {
      for (final dealt in generator.deal()) {
        counts[dealt.piece] = (counts[dealt.piece] ?? 0) + 1;
      }
    }
    int shapeCount(List<Piece> orientations) =>
        orientations.fold(0, (sum, p) => sum + (counts[p] ?? 0));

    test('deals every orientation of every shape', () {
      for (final piece in PieceCatalog.standard) {
        expect(counts[piece], isNotNull, reason: '$piece');
      }
    });

    test('a shape is not more likely just for having more orientations', () {
      final l = PieceCatalog.shapes.firstWhere(
        (s) => s.contains(Piece.fromRows(['###', '#..'])),
      );
      final i4 = PieceCatalog.shapes.firstWhere(
        (s) => s.contains(Piece.fromRows(['####'])),
      );
      expect(shapeCount(l) / shapeCount(i4), closeTo(1, 0.1));
    });

    test('the 3x3 square is rarer than the 2-bar', () {
      final square = PieceCatalog.shapes.firstWhere(
        (s) => s.contains(Piece.fromRows(['###', '###', '###'])),
      );
      final bar = PieceCatalog.shapes.firstWhere(
        (s) => s.contains(Piece.fromRows(['##'])),
      );
      expect(shapeCount(square), lessThan(shapeCount(bar) / 2));
    });
  });
}
