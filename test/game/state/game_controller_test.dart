import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:octuplex/game/core/board/board.dart';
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

  test('starts with an emoty 8x8 board', () {
    final state = containerWithSeed(1).read(gameControllerProvider);
    expect(state.board, Board.empty(8));
  });

  test('starts with a full tray of three pieces', () {
    final state = containerWithSeed(1).read(gameControllerProvider);
    expect(state.tray, hasLength(3));
    expect(state.tray, everyElement(isNotNull));
  });

  test('the smae seed starts the same game', () {
    final a = containerWithSeed(5).read(gameControllerProvider);
    final b = containerWithSeed(5).read(gameControllerProvider);
    expect(a.tray, b.tray);
  });
}
