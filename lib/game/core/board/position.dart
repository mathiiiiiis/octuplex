final class Position {
  const Position(this.col, this.row);

  final int col;
  final int row;

  Position operator +(Position other) =>
      Position(col + other.col, row + other.row);

  @override
  bool operator ==(Object other) =>
      other is Position && other.col == col && other.row == row;

  @override
  int get hashCode => Object.hash(col, row);

  @override
  String toString() => '($col, $row)';
}
