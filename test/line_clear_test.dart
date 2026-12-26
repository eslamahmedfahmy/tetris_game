import 'package:flutter_test/flutter_test.dart';
import 'package:tetris_game/line_clear.dart';
import 'package:tetris_game/values.dart';

void main() {
  test('clears adjacent rows and keeps survivors in order', () {
    final top = <Tetromino?>[Tetromino.T, null, null];
    final middle = <Tetromino?>[null, Tetromino.S, null];
    final bottom = <Tetromino?>[null, null, Tetromino.L];
    final board = [
      top,
      middle,
      List<Tetromino?>.filled(3, Tetromino.I),
      List<Tetromino?>.filled(3, Tetromino.J),
      bottom,
    ];

    expect(clearFullRows(board), 2);
    expect(board, [
      [null, null, null],
      [null, null, null],
      top,
      middle,
      bottom,
    ]);
    board.first[0] = Tetromino.I;
    expect(board[1][0], isNull);
  });

  test('clearing the top row leaves a full-width empty row', () {
    final board = <List<Tetromino?>>[
      [Tetromino.I, Tetromino.I, Tetromino.I],
      [null, Tetromino.O, null],
    ];

    expect(clearFullRows(board), 1);
    expect(board, [
      [null, null, null],
      [null, Tetromino.O, null],
    ]);
    expect(clearFullRows(board), 0);
  });
}
