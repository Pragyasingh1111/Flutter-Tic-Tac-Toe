# Tic Tac Toe Game

## Project Overview
A two-player Tic Tac Toe game developed using Flutter, where a user plays against the computer. The computer makes random moves, and the game automatically detects wins and draws.

## Technologies Used
- Flutter
- Dart
- Material Design

## Features
- Interactive 3×3 Tic Tac Toe grid.
- Player uses X and computer uses O.
- Random computer moves.
- Automatic winner and draw detection.
- Score tracking for player, computer, and draws.
- Game-over protection.
- Restart Game functionality.
- Responsive scrolling layout.

## How to Run
1. Install Flutter SDK.
2. Open the project folder in VS Code.
3. Open the terminal.
4. Run `flutter pub get`.
5. Run `flutter run -d chrome` to launch the web version.

## Project Structure
- `lib/main.dart` – Contains the complete game UI and game logic.
- `pubspec.yaml` – Contains project configuration and dependencies.
- `README.md` – Project documentation.

## Game Rules
- The player plays as X.
- The computer plays as O.
- First to complete a row, column, or diagonal wins.
- If all nine cells are filled without a winner, the game is a draw.
