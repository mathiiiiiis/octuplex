import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:octuplex/game/core/board/board.dart';
import 'package:octuplex/game/core/board/position.dart';
import 'package:octuplex/game/core/rules/placement.dart';
import 'package:octuplex/game/state/game_controller.dart';
import 'package:octuplex/game/state/random_provider.dart';

void main() {
  ProviderContainer containerWithSeed(int seed) {
    final container = ProviderContainer(
      overrides: [randomProvider.overrideWithValue(Random(seed))],
    );
    addTearDown(container.dispose);
    return container;
  }

  Position firstFit(ProviderContainer container, int slot) {
    final state = container.read(gameControllerProvider);
    final piece = state.tray[slot]!.piece;
    for (var row = 0; row < state.board.size; row++) {
      for (var col = 0; col < state.board.size; col++) {
        final origin = Position(col, row);
        if (state.board.canPlace(piece, origin)) return origin;
      }
    }
    throw StateError('slot $slot fits nowhere');
  }

  test('starts with an empty 8x8 board', () {
    final state = containerWithSeed(1).read(gameControllerProvider);
    expect(state.board, Board.empty(8));
  });

  test('starts with a full tray of three pieces', () {
    final state = containerWithSeed(1).read(gameControllerProvider);
    expect(state.tray, hasLength(3));
    expect(state.tray, everyElement(isNotNull));
  });

  test('the same seed starts the same game', () {
    final a = containerWithSeed(5).read(gameControllerProvider);
    final b = containerWithSeed(5).read(gameControllerProvider);
    expect(a.tray, b.tray);
  });

  group('place', () {
    test('puts the piece on the board and empties its slot', () {
      final container = containerWithSeed(1);
      final controller = container.read(gameControllerProvider.notifier);
      final trayPiece = container.read(gameControllerProvider).tray[1]!;

      expect(controller.place(1, const Position(0, 0)), isTrue);

      final state = container.read(gameControllerProvider);
      expect(
        state.board,
        Board.empty(8).place(trayPiece, const Position(0, 0)),
      );
      expect(state.tray[1], isNull);
      expect(state.tray[0], isNotNull);
      expect(state.tray[2], isNotNull);
    });

    test('scores the placed cells', () {
      final container = containerWithSeed(1);
      final cells = container
          .read(gameControllerProvider)
          .tray[1]!
          .piece
          .cells
          .length;

      container
          .read(gameControllerProvider.notifier)
          .place(1, const Position(0, 0));

      expect(container.read(gameControllerProvider).score.points, cells);
    });

    test('does nothing when the piece does not fit', () {
      final container = containerWithSeed(1);
      final before = container.read(gameControllerProvider);

      final placed = container
          .read(gameControllerProvider.notifier)
          .place(0, const Position(8, 0));

      expect(placed, isFalse);
      expect(container.read(gameControllerProvider), same(before));
    });

    test('does nothing for an already empty slot', () {
      final container = containerWithSeed(1);
      final controller = container.read(gameControllerProvider.notifier);
      controller.place(0, const Position(0, 0));
      final before = container.read(gameControllerProvider);

      expect(controller.place(0, const Position(4, 4)), isFalse);
      expect(container.read(gameControllerProvider), same(before));
    });

    test('deals a new tray once all three pieces are placed', () {
      final container = containerWithSeed(1);
      final controller = container.read(gameControllerProvider.notifier);
      final firstIds = container
          .read(gameControllerProvider)
          .tray
          .map((p) => p!.id)
          .toSet();

      for (var slot = 0; slot < 3; slot++) {
        expect(controller.place(slot, firstFit(container, slot)), isTrue);
      }

      final tray = container.read(gameControllerProvider).tray;
      expect(tray, everyElement(isNotNull));
      expect(tray.map((p) => p!.id).toSet().intersection(firstIds), isEmpty);
    });
  });

  group('game over', () {
    test('a new game is not over', () {
      final state = containerWithSeed(1).read(gameControllerProvider);
      expect(state.isGameOver, isFalse);
    });

    ProviderContainer playUntilStuck(int seed) {
      final container = containerWithSeed(seed);
      final controller = container.read(gameControllerProvider.notifier);
      while (!container.read(gameControllerProvider).isGameOver) {
        final tray = container.read(gameControllerProvider).tray;
        final slot = tray.indexWhere(
          (p) =>
              p != null &&
              container
                  .read(gameControllerProvider)
                  .board
                  .fitsAnywhere(p.piece),
        );
        controller.place(slot, firstFit(container, slot));
      }
      return container;
    }

    test('ends once no tray piece first anywhere', () {
      final state = playUntilStuck(1).read(gameControllerProvider);
      for (final trayPiece in state.tray.nonNulls) {
        expect(state.board.fitsAnywhere(trayPiece.piece), isFalse);
      }
    });

    test('restart starts a fresh game', () {
      final container = playUntilStuck(1);
      container.read(gameControllerProvider.notifier).restart();

      final state = container.read(gameControllerProvider);
      expect(state.isGameOver, isFalse);
      expect(state.board, Board.empty(8));
      expect(state.score.points, 0);
      expect(state.tray, everyElement(isNotNull));
    });
  });
}
