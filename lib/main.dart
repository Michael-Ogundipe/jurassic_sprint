import 'package:flame/game.dart';
import 'package:flutter/material.dart';

import 'jurassic_sprint_game.dart';

void main() {
  final game = JurassicSprintGame();
  runApp(JurassicSprintApp(game: game));
}

class JurassicSprintApp extends StatelessWidget {
  const JurassicSprintApp({super.key, required this.game});

  final JurassicSprintGame game;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFF1E2427),
        body: Center(
          child: AspectRatio(
            aspectRatio: 16 / 9,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: game.handleTap,
              child: GameWidget<JurassicSprintGame>(
                game: game,
                loadingBuilder: (_) => const ColoredBox(
                  color: Color(0xFF1E2427),
                  child: Center(child: CircularProgressIndicator()),
                ),
                errorBuilder: (_, error) => ColoredBox(
                  color: const Color(0xFF1E2427),
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        error.toString(),
                        style: const TextStyle(color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
                overlayBuilderMap: {
                  gameOverOverlayId: (context, game) =>
                      GameOverOverlay(game: game),
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class GameOverOverlay extends StatelessWidget {
  const GameOverOverlay({super.key, required this.game});

  final JurassicSprintGame game;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.black54,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: Card(
            color: const Color(0xFFF4F1E8),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'RUN OVER',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text('Score: ${game.score}'),
                  Text('Best: ${game.bestScore}'),
                  const SizedBox(height: 18),
                  FilledButton.icon(
                    onPressed: game.restart,
                    icon: const Icon(Icons.replay),
                    label: const Text('Run again'),
                  ),
                  const SizedBox(height: 8),
                  const Text('Press Space or tap to restart'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
