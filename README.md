# tetris_game

Tetris in Flutter: a 10-column board, falling tetromino pieces, line clears, a score, and on-screen rotate and
move controls.

| Board | Game over |
| --- | --- |
| ![Board](docs/screenshots/board.png) | ![Game over](docs/screenshots/game-over.png) |

Both are real captures from this branch's web build. The game over screen appeared on its own because nobody
was tapping in the headless browser, so the pieces stacked up.

## Run it

```bash
flutter pub get
flutter run            # or: flutter run -d chrome
```

## Project layout

```
lib/main.dart    app entry point
lib/board.dart   the board widget, the game loop, line clearing, scoring, the game over dialog
lib/line_clear.dart  settled-row compaction and line counting
lib/piece.dart   the seven tetrominoes, their shapes and rotations
lib/pixel.dart   one cell of the board
lib/values.dart  board dimensions and colours
test/            widget test for the board
web/             web target, used for the screenshots above
```

## Verification

```sh
flutter analyze
flutter test
```

Tests cover rendering the board and clearing rows without corrupting the grid. Each cleared line scores one point. CI also checks the Android debug build.
