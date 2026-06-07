import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/game_provider.dart';
import '../widgets/adivinado_view.dart';
import '../widgets/adivinando_view.dart';
import '../widgets/no_adivinado_view.dart';

class GamePage extends StatelessWidget {
  const GamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Adivinador de Números'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Consumer<GameProvider>(
        builder: (context, provider, child) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: _buildBody(provider),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBody(GameProvider provider) {
    switch (provider.gameState) {
      case GameState.noAdivinado:
        return NoAdivinadoView(provider: provider);
      case GameState.adivinando:
        return AdivinandoView(provider: provider);
      case GameState.adivinado:
        return AdivinadoView(provider: provider);
    }
  }
}
