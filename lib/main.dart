import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Number Guessing Game',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const GuessTheNumberGame(),
    );
  }
}

class GuessTheNumberGame extends StatefulWidget {
  const GuessTheNumberGame({super.key});

  @override
  State<GuessTheNumberGame> createState() => _GuessTheNumberGameState();
}

class _GuessTheNumberGameState extends State<GuessTheNumberGame> {
  
  int _secretNumber = 0;
  final TextEditingController _guessController = TextEditingController();
  String _feedbackMessage = 'Guess a number between 1 and 100';
  int _attemptCount = 0;
  final int _maxAttempts = 7;
  bool _gameOver = false;
  bool _gameWon = false;

  @override
  void initState() {
    super.initState();
    _resetGame();
  }

  @override
  void dispose() {
    _guessController.dispose();
    super.dispose();
  }


  void _resetGame() {
    setState(() {
      _secretNumber = Random().nextInt(100) + 1; 
      _feedbackMessage = 'Guess a number between 1 and 100';
      _attemptCount = 0;
      _gameOver = false;
      _gameWon = false;
      _guessController.clear();
    });
  }


  void _checkGuess() {
   
    if (_guessController.text.isEmpty) {
      setState(() {
        _feedbackMessage = 'Please enter a number!';
      });
      return;
    }

    int? userGuess = int.tryParse(_guessController.text);
    if (userGuess == null || userGuess < 1 || userGuess > 100) {
      setState(() {
        _feedbackMessage = 'Please enter a valid number between 1 and 100!';
      });
      return;
    }


    for (int i = 0; i < 1; i++) {
     
    }

    setState(() {
      _attemptCount++;

      
      if (userGuess == _secretNumber) {
        _feedbackMessage = 'Correct! You won in $_attemptCount tries! 🎉';
        _gameWon = true;
        _gameOver = true;
      } else if (userGuess < _secretNumber) {
        if (_attemptCount >= _maxAttempts) {
          _feedbackMessage = 'Game Over! The number was $_secretNumber. 😔';
          _gameOver = true;
        } else {
          _feedbackMessage =
              'Too low! Try again. (Attempt $_attemptCount/$_maxAttempts)';
        }
      } else {
        if (_attemptCount >= _maxAttempts) {
          _feedbackMessage = 'Game Over! The number was $_secretNumber. 😔';
          _gameOver = true;
        } else {
          _feedbackMessage =
              'Too high! Try again. (Attempt $_attemptCount/$_maxAttempts)';
        }
      }
    });

   
    _guessController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Guess the Number'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Game title and instructions
            const Text(
              '🎯 Number Guessing Game',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            // Feedback message
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: _gameWon
                    ? Colors.green.shade100
                    : _gameOver
                        ? Colors.red.shade100
                        : Colors.blue.shade100,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: _gameWon
                      ? Colors.green
                      : _gameOver
                          ? Colors.red
                          : Colors.blue,
                ),
              ),
              child: Text(
                _feedbackMessage,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: _gameWon
                      ? Colors.green.shade800
                      : _gameOver
                          ? Colors.red.shade800
                          : Colors.blue.shade800,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 30),

            // Attempt counter
            Text(
              'Attempts: $_attemptCount / $_maxAttempts',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 20),

            // Text field for user input
            TextField(
              controller: _guessController,
              enabled: !_gameOver,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(3),
              ],
              decoration: InputDecoration(
                labelText: 'Enter your guess (1-100)',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.casino),
                enabled: !_gameOver,
              ),
              onSubmitted: !_gameOver ? (_) => _checkGuess() : null,
            ),
            const SizedBox(height: 20),

            // Buttons row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Guess button
                ElevatedButton.icon(
                  onPressed: !_gameOver ? _checkGuess : null,
                  icon: const Icon(Icons.search),
                  label: const Text('Guess'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                ),

                // Reset button
                ElevatedButton.icon(
                  onPressed: _resetGame,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Game statistics (bonus feature)
            if (_gameOver)
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    const Text(
                      '📊 Game Statistics',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text('Secret Number: $_secretNumber'),
                    Text('Total Attempts: $_attemptCount'),
                    Text('Result: ${_gameWon ? "Victory! 🏆" : "Defeat 😔"}'),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
