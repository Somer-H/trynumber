import 'package:flutter/material.dart';

enum GameState {
  noAdivinado,
  adivinando,
  adivinado,
}

class GameProvider extends ChangeNotifier {
  int _min = 1;
  int _max = 100;
  int _attempts = 0;
  final int _maxAttempts = 7;
  GameState _gameState = GameState.noAdivinado;

  int get min => _min;
  int get max => _max;
  int get attempts => _attempts;
  int get maxAttempts => _maxAttempts;
  GameState get gameState => _gameState;

  int get currentGuess => (_min + _max) ~/ 2;

  void startGame() {
    _min = 1;
    _max = 100;
    _attempts = 0;
    _gameState = GameState.adivinando;
    notifyListeners();
  }

  void guessHigher() {
    if (_gameState != GameState.adivinando) return;

    _min = currentGuess + 1;
    _incrementAttempt();
  }

  void guessLower() {
    if (_gameState != GameState.adivinando) return;

    _max = currentGuess - 1;
    _incrementAttempt();
  }

  void guessCorrect() {
    if (_gameState != GameState.adivinando) return;

    _gameState = GameState.adivinado;
    notifyListeners();
  }

  void _incrementAttempt() {
    _attempts++;

    if (_min > _max || _attempts >= _maxAttempts) {
      _gameState = GameState.noAdivinado;
    }

    notifyListeners();
  }
}
