import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tetris_game/board.dart';
import 'package:tetris_game/main.dart';
import 'package:tetris_game/values.dart';

void main() {
  testWidgets('the app opens on the game board', (tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(GameBoard), findsOneWidget);

    // The board runs a game loop; stop it before the test ends.
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('landing scores both adjacent full lines before the next piece',
      (tester) async {
    final originalBoard = gameBoard;
    addTearDown(() => gameBoard = originalBoard);
    gameBoard = List.generate(
      colLength,
      (row) => List<Tetromino?>.filled(
        rowLength,
        row >= colLength - 2 ? Tetromino.I : null,
      ),
    );
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(seconds: 4));

    expect(find.text('Score: 2'), findsOneWidget);
    expect(gameBoard.map((row) => row.length), everyElement(rowLength));
    expect(gameBoard.expand((row) => row).whereType<Tetromino>(), hasLength(4));
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
