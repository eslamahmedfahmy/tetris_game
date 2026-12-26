import 'package:tetris_game/values.dart';

/// Compacts settled rows in place and returns the number of lines cleared.
int clearFullRows(List<List<Tetromino?>> board) {
  if (board.isEmpty) return 0;
  final width = board.first.length;
  var writeRow = board.length - 1;
  for (var readRow = board.length - 1; readRow >= 0; readRow--) {
    final row = board[readRow];
    if (row.every((cell) => cell != null)) continue;
    board[writeRow--] = row;
  }

  final cleared = writeRow + 1;
  while (writeRow >= 0) {
    board[writeRow--] = List<Tetromino?>.filled(width, null);
  }
  return cleared;
}
