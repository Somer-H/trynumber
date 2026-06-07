import 'package:flutter/material.dart';

import '../provider/game_provider.dart';
import 'game_button.dart';

class NoAdivinadoView extends StatelessWidget {
  final GameProvider provider;

  const NoAdivinadoView({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final bool lost = provider.attempts >= provider.maxAttempts;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          lost ? Icons.sentiment_very_dissatisfied : Icons.psychology,
          size: 100,
          color: lost ? Colors.red : Colors.blue,
        ),
        const SizedBox(height: 24),
        Text(
          lost
              ? '¡No pude adivinarlo en ${provider.maxAttempts} intentos!'
              : 'Piensa en un número del 1 al 100',
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        if (!lost)
          const Text(
            'Yo intentaré adivinarlo preguntándote si es más alto o más bajo.',
            style: TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
        const SizedBox(height: 48),
        GameButton(
          text: lost ? 'Volver a Jugar' : '¡Ya lo pensé! Empezar',
          icon: lost ? Icons.refresh : Icons.play_arrow,
          color: Colors.green,
          onPressed: provider.startGame,
        ),
      ],
    );
  }
}
