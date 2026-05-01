# Wordle Demo — Qt 6 / QML / C++

A desktop implementation of the popular word game Wordle, built with Qt 6, QML, and C++ as a demo project.

---

## Features

- 6 attempts to guess a randomly selected 5-letter word
- Color-coded feedback after each guess:
  - 🟩 **Green** — correct letter, correct position
  - 🟧 **Orange** — correct letter, wrong position
  - ⬛ **Gray** — letter not in the word
- On-screen QWERTY keyboard with color feedback
- Invalid word detection against a built-in word list (~14,000 words)
- Animated letter tiles on input
- Smooth color transition animations
- Win / Lose popups with Restart and Quit options
- Correct word revealed on loss
- Full reset support — new random word each game
- Maximized window on launch

---

## Project Structure

```
WordleDemo/
├── main.cpp              # App entry point, registers LetterChecker with QML
├── letterchecker.h       # LetterChecker class declaration + LetterState enum
├── letterchecker.cpp     # Game logic: word validation, letter checking, reset
├── Main.qml              # UI: game board, keyboard, popups, animations
├── resourcefile.qrc      # Qt resource file (embeds words.txt)
└── words.txt             # English word list used for validation and target selection
```

---

## Architecture

The project follows a clean separation between backend and frontend:

**C++ (Backend) — `LetterChecker`**
- Loads the word list from the embedded resource at startup
- Selects a random target word via `reset()`
- Validates user input with `isValidWord()`
- Compares the guess against the target with `checkWord()`, returning a `QVector<LetterState>` for each letter
- Exposes the target word via `gettertargetWord()` (shown on loss)

**QML (Frontend) — `Main.qml`**
- Handles keyboard input and game state (current row, current index)
- Renders the 6×5 letter grid and QWERTY keyboard
- Updates letter and keyboard colors based on `LetterState` values
- Manages popups for invalid words, win, and loss conditions
- Calls `LetterChecker` methods via `setContextProperty` bridge

---

## How to Play

| Action | Key |
|---|---|
| Type a letter | A–Z on keyboard |
| Submit guess | Enter |
| Delete a letter | Backspace |
| Restart after win/loss | Click **Restart** in popup |
| Quit | Click **Quit** in popup |

- You must enter a valid English word before submitting
- Letters cannot be deleted from a previously submitted row
- The game ends when you guess correctly or exhaust all 6 attempts

---

## Edge Cases Handled

- Words not in the dictionary are rejected with a popup
- Duplicate letters are handled correctly (e.g. guessing "LLAMA" for "HELLO" won't double-count L)
- A letter already marked Correct cannot be downgraded to Misplaced in subsequent guesses
- Keyboard input is blocked while popups are open
- Backspace is disabled after the game ends

---

## Notes

- The word list is embedded directly into the application binary via Qt's resource system — no external file access required at runtime
- Target word is printed to the debug console during development (`qDebug`)
