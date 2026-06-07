import 'package:flutter/material.dart';

import '../provider/game_provider.dart';
import 'game_button.dart';

class AdivinadoView extends StatelessWidget {
  final GameProvider provider;

  const AdivinadoView({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(
          Icons.emoji_events,
          size: 100,
          color: Colors.amber,
        ),
        const SizedBox(height: 24),
        const Text(
          '¡Adivinado!',
          style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Text(
          'El número era ${provider.currentGuess}\nLo adiviné en ${provider.attempts} intentos.',
          style: const TextStyle(fontSize: 20),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 48),
        GameButton(
          text: 'Volver a Jugar',
          icon: Icons.refresh,
          color: Colors.green,
          onPressed: provider.startGame,
        ),
      ],
    );
  }
}
