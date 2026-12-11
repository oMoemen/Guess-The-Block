# Guess the Block

Guess the Block is a two-player Minecraft block guessing game built with Flutter. Players use the same game code to get the same board, secretly choose a block, and mark blocks as they rule them out.

## How to play

1. Press **New Game** and choose a grid size, or set a preferred size in **Settings**.
2. Share the game code with the other player.
3. The other player presses **Join Game** and enters the code.
4. Each player secretly chooses one block.
5. Ask questions and tap blocks to mark the ones you have ruled out.
6. Keep playing until you guess the other player’s block.

Both players see the same board. The game code does not connect devices or sync choices and marks, so players should ask questions and share guesses themselves.

## Settings

Settings include the preferred grid size, block name labels, sound effects, and confirmation prompts. Choose **Ask each time** if you want to select a grid size whenever you start a new game.

## Grid sizes

Boards range from 2×2 to 10×10. Entering the same game code gives both players the same board.

## Running the app

Make sure Flutter is installed and the project’s dependencies and assets are set up. Then run:

flutter pub get
flutter run

The app uses the block images and Minecraft-style font included in the project. Keep those assets and their declarations in `pubspec.yaml`.