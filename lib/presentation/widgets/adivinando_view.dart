import 'package:flutter/material.dart';

import '../provider/game_provider.dart';
import 'game_button.dart';

class AdivinandoView extends StatelessWidget {
  final GameProvider provider;

  const AdivinandoView({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Intento ${provider.attempts + 1} de ${provider.maxAttempts}',
          style: const TextStyle(
            fontSize: 18,
            color: Colors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 32),
        const Text(
          '¿Es este tu número?',
          style: TextStyle(fontSize: 20),
        ),
        const SizedBox(height: 16),
        Text(
          '${provider.currentGuess}',
          style: const TextStyle(
            fontSize: 80,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        const SizedBox(height: 48),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            GameButton(
              text: 'Es Menor',
              icon: Icons.arrow_downward,
              color: Colors.orange,
              onPressed: provider.guessLower,
            ),
            GameButton(
              text: 'Es Mayor',
              icon: Icons.arrow_upward,
              color: Colors.purple,
              onPressed: provider.guessHigher,
            ),
          ],
        ),
        const SizedBox(height: 32),
        GameButton(
          text: '¡Es Correcto!',
          icon: Icons.check_circle,
          color: Colors.green,
          onPressed: provider.guessCorrect,
        ),
      ],
    );
  }
}
