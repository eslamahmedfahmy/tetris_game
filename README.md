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
lib/piece.dart   the seven tetrominoes, their shapes and rotations
lib/pixel.dart   one cell of the board
lib/values.dart  board dimensions and colours
test/            widget test for the board
web/             web target, used for the screenshots above
```

## Verification

| Check | Command | Result |
| --- | --- | --- |
| Static analysis | `flutter analyze` | No issues found (9 before) |
| Widget test | `flutter test` | 1 test passed |
| Web build | `flutter build web --release` | Built `build/web` |
| Screenshots | headless Chrome at 390x844 against that build | `docs/screenshots/board.png`, `game-over.png` |
| Android APK | `flutter build apk --debug` | Run by GitHub Actions on every push and pull request |

What the branch changed to get there:

- The Material import moved to `material_ui` in six files, so the analyzer is clean.
- Three `default:` clauses in `lib/piece.dart` were unreachable, because the `switch` already covers every
  `Direction` and rotation case. Removed.
- A real bug fixed: the game loop's `Timer.periodic` was never stored and never cancelled, so it kept firing
  `setState` after the board was gone. It is now held in a field, cancelled in `dispose`, and cancelled before
  a new loop starts.
- The default counter test tapped a counter this app does not have, so it could never pass. Replaced by a
  widget test that opens the app on a phone-sized surface and checks the board renders, then disposes the tree
  so the loop stops.
- Android was on the 2022 Gradle setup, which current Flutter refuses to build, so the APK step would have
  failed. Moved to Gradle 9.5.0 / AGP 9.3.1 / Kotlin 2.4.20 with the same applicationId and namespace.
- MIT LICENSE, the CI workflow and a `.gitignore` (the repo had none).

Not verified: the Android APK beyond what CI runs, and nothing was tested on a physical device.
