# Haskell Hangman GUI

A terminal-based Hangman game written in Haskell, featuring a colorful ASCII interface and persistent guess tracking.

## Project Structure

```text
.
├── HangmanGUI.hs        # Main game logic and UI
└── hangman/
    └── word.txt         # The word to be guessed (Configurable)
```

## Prerequisites

- [GHC (Glasgow Haskell Compiler)](https://www.haskell.org/ghc/) installed on your system.

## Setup

1. **Set the Word**: Open `hangman/word.txt` and enter the word you want the player to guess. Only the first line will be used.

## How to Run

You can run the game directly using `runhaskell`:

```bash
runhaskell HangmanGUI.hs
```

Alternatively, compile it for better performance:

```bash
ghc -o hangman-game HangmanGUI.hs
./hangman-game
```

## How to Play

1. The game will display the hidden word using underscores (`_`).
2. Enter a single letter or the full word at the prompt.
3. The game is case-insensitive (all inputs are converted to uppercase).
4. The interface updates after every guess, showing your progress and the total number of attempts.
5. The game ends when you successfully guess the full word.

## Features

- **Terminal GUI**: Utilizes ANSI escape codes for a bold, colorful title and a clean interface.
- **Full Word Guessing**: Allows players to attempt to guess the entire word at once for an early victory.
