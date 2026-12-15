final class Score {
  const Score({this.points = 0, this.combo = 0, this.movesWithoutClear = 0});

  final int points;
  final int combo;
  final int movesWithoutClear;

  static const pointsPerLine = 10;

  //placements without a clear before the combo breaks
  static const comboGrace = 3;

  Score afterPlacement({required int cellsPlaced, required int linesCleared}) {
    if (linesCleared == 0) {
      final misses = movesWithoutClear + 1;
      return Score(
        points: points + cellsPlaced,
        combo: misses >= comboGrace ? 0 : combo,
        movesWithoutClear: misses,
      );
    }
    final nextCombo = combo + 1;
    final lineBonus = pointsPerLine * linesCleared * linesCleared;
    return Score(
      points: points + cellsPlaced + lineBonus * nextCombo,
      combo: nextCombo,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is Score &&
      other.points == points &&
      other.combo == combo &&
      other.movesWithoutClear == movesWithoutClear;

  @override
  int get hashCode => Object.hash(points, combo, movesWithoutClear);

  @override
  String toString() =>
      'Score($points, combo $combo, $movesWithoutClear without clear)';
}
