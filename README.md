#  Number Guessing Game - Mobile Assignment #2

A Flutter-based number guessing game that demonstrates comprehensive state management, conditional logic, and interactive UI development.

## 📋 Assignment Objectives

✅ **State Management**: Demonstrate comprehensive understanding of managing state within a `StatefulWidget`  
✅ **Control Flow**: Use `if/else` statements and for loops to control game logic and UI  
✅ **Interactive UI**: Practice building an interactive UI that responds to user input with dynamic feedback

##  Game Features

### Core Functionality

- **Random Number Generation**: App generates a secret number between 1 and 100
- **User Input Validation**: Only accepts valid numbers within the specified range
- **Real-time Feedback**: Provides immediate feedback on each guess (too high, too low, or correct)
- **Attempt Tracking**: Counts and displays the number of attempts made

### Challenge Features

- **Limited Attempts**: Maximum of 7 attempts to guess the number
- **Game Over Logic**: Automatically ends game when max attempts reached
- **Win/Loss States**: Different UI states for winning and losing scenarios
- **Game Statistics**: Shows final statistics when game ends

### UI/UX Enhancements

- **Modern Material Design**: Uses Material 3 design principles
- **Color-coded Feedback**: Different colors for different game states
- **Responsive Layout**: Clean, centered layout that works on different screen sizes
- **Input Formatting**: Restricts input to numbers only with character limits
- **Accessibility**: Proper labels, tooltips, and keyboard navigation

## 🛠️ Technical Implementation

### State Variables

```dart
int _secretNumber = 0;                    // The secret number to guess
TextEditingController _guessController;   // Controls the input field
String _feedbackMessage;                  // User feedback message
int _attemptCount = 0;                    // Current attempt number
final int _maxAttempts = 7;               // Maximum allowed attempts
bool _gameOver = false;                   // Game state flag
bool _gameWon = false;                    // Win state flag
```

### Key Functions

#### `_resetGame()`

- Generates new random number between 1-100
- Resets all state variables to initial values
- Called during `initState()` and when Reset button is pressed

#### `_checkGuess()`

- Validates user input
- Implements core game logic with `if/else` statements
- Updates feedback messages based on guess comparison
- Manages attempt counting and game over conditions
- Uses `setState()` for UI updates

### Control Flow Implementation

#### If/Else Logic

```dart
if (userGuess == _secretNumber) {
    // Correct guess - player wins
} else if (userGuess < _secretNumber) {
    // Guess too low
} else {
    // Guess too high
}
```

#### For Loop Usage

```dart
for (int i = 0; i < 1; i++) {
    // Demonstrates for loop usage as required
    // Could be extended for animations or delays
}
```

## 🎨 UI Components

### Main Elements

- **AppBar**: Shows game title "Guess the Number"
- **Feedback Container**: Color-coded message display with border styling
- **Attempt Counter**: Shows current attempts vs maximum allowed
- **Input Field**: Number-only TextField with validation
- **Action Buttons**: Guess and Reset buttons with icons
- **Statistics Panel**: Shows final game statistics (appears on game end)

### Visual States

- **Normal State**: Blue theme for ongoing game
- **Win State**: Green theme when player guesses correctly
- **Game Over State**: Red theme when attempts exhausted

## 🚀 How to Run

1. **Prerequisites**

   ```bash
   flutter doctor  # Ensure Flutter is properly installed
   ```

2. **Clone and Setup**

   ```bash
   git clone [repository-url]
   cd module2_game_assignment
   flutter pub get
   ```



## 🎯 How to Play

1. **Start**: The app generates a random number between 1-100
2. **Guess**: Enter your guess in the input field
3. **Feedback**: Receive immediate feedback:
   - "Too low! Try again" - Your guess is below the secret number
   - "Too high! Try again" - Your guess is above the secret number
   - "Correct! You won in X tries!" - You found the number!
4. **Limits**: You have 7 attempts maximum
5. **Reset**: Start a new game anytime with the Reset button





## 📝 Assignment Requirements Checklist

### Part 1: Project Setup ✅

- [x] Created new Flutter project with `flutter create module2_game_assignment`
- [x] Opened project and navigated to `lib/main.dart`
- [x] Maintained basic MaterialApp and Scaffold structure

### Part 2: Number Guessing Game ✅

- [x] Changed AppBar title to 'Guess the Number'
- [x] Created StatefulWidget for main game screen
- [x] Implemented all required state variables
- [x] Created `_resetGame()` function with proper initialization
- [x] Built complete UI with all required components
- [x] Implemented `_checkGuess()` function with if/else logic
- [x] Added for loop demonstration
- [x] Proper setState() usage for UI updates

### Challenge: Limit Attempts ✅

- [x] Added `_maxAttempts = 7` variable
- [x] Modified `_checkGuess()` logic with attempt limits
- [x] Implemented game over conditions
- [x] Added button disable functionality when game ends




**Created by**: Muhammad Farhan Editya  
**Course**: Mobile Development  
**Assignment**: Module 2 - Number Guessing Game  

