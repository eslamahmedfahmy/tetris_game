import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tetris_game/board.dart';
import 'package:tetris_game/main.dart';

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
}
