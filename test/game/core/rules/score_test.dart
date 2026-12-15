import 'package:flutter_test/flutter_test.dart';
import 'package:octuplex/game/core/rules/score.dart';

void main() {
  test('starts at zero', () {
    expect(const Score(), const Score(points: 0, combo: 0));
  });

  test('a placement without a clear scores one point per cell', () {
    final score = const Score().afterPlacement(cellsPlaced: 4, linesCleared: 0);
    expect(score.points, 4);
    expect(score.combo, 0);
  });

  test('one line on a fresh combo adds 10', () {
    final score = const Score().afterPlacement(cellsPlaced: 3, linesCleared: 1);
    expect(score.points, 3 + 10);
    expect(score.combo, 1);
  });

  test('more lines at once grow quadratically', () {
    int bonus(int lines) => const Score()
        .afterPlacement(cellsPlaced: 0, linesCleared: lines)
        .points;
    expect(bonus(1), 10);
    expect(bonus(2), 40);
    expect(bonus(3), 90);
  });

  test('consecutive clears multiply the line bonus by the combo', () {
    final first = const Score().afterPlacement(cellsPlaced: 0, linesCleared: 1);
    final second = first.afterPlacement(cellsPlaced: 0, linesCleared: 1);
    final third = second.afterPlacement(cellsPlaced: 0, linesCleared: 1);
    expect(third.combo, 3);
    expect(third.points, 10 + 20 + 30);
  });

  test('the combo survives up to two placements without a clear', () {
    var score = const Score().afterPlacement(cellsPlaced: 0, linesCleared: 1);
    score = score.afterPlacement(cellsPlaced: 1, linesCleared: 0);
    score = score.afterPlacement(cellsPlaced: 1, linesCleared: 0);
    expect(score.combo, 1);
    score = score.afterPlacement(cellsPlaced: 0, linesCleared: 1);
    expect(score.combo, 2);
  });

  test('the third placement without a clear breaks the combo', () {
    var score = const Score().afterPlacement(cellsPlaced: 0, linesCleared: 1);
    for (var i = 0; i < 3; i++) {
      score = score.afterPlacement(cellsPlaced: 1, linesCleared: 0);
    }
    expect(score.combo, 0);
  });

  test('a clear resets the misses', () {
    var score = const Score().afterPlacement(cellsPlaced: 1, linesCleared: 0);
    score = score.afterPlacement(cellsPlaced: 0, linesCleared: 1);
    expect(score.movesWithoutClear, 0);
  });
}
