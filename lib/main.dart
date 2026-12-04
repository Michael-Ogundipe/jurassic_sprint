import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'jurassic_sprint_game.dart';

void main() {
  final game = JurassicSprintGame();
  runApp(JurassicSprintApp(game: game));
}

class JurassicSprintApp extends StatefulWidget {
  const JurassicSprintApp({super.key, required this.game});

  final JurassicSprintGame game;

  @override
  State<JurassicSprintApp> createState() => _JurassicSprintAppState();
}

class _JurassicSprintAppState extends State<JurassicSprintApp> {
  final FocusNode _gameFocusNode = FocusNode(debugLabel: 'Game controls');

  JurassicSprintGame get game => widget.game;

  @override
  void dispose() {
    _gameFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFF1E2427),
        body: Center(
          child: AspectRatio(
            aspectRatio: 16 / 9,
            child: Focus(
              focusNode: _gameFocusNode,
              autofocus: true,
              onKeyEvent: (node, event) {
                if (event is KeyDownEvent) {
                  final key = event.logicalKey;
                  final isGameKey =
                      key == LogicalKeyboardKey.space ||
                      key == LogicalKeyboardKey.arrowUp ||
                      key == LogicalKeyboardKey.keyP ||
                      key == LogicalKeyboardKey.escape;
                  if (isGameKey) {
                    game.handleKey(key);
                    return KeyEventResult.handled;
                  }
                }
                return KeyEventResult.ignored;
              },
              child: Listener(
                onPointerDown: (_) => _gameFocusNode.requestFocus(),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    GestureDetector(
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
                          startOverlayId: (context, game) =>
                              SprintStatusOverlay(
                                title: 'JURASSIC SPRINT',
                                message:
                                    'Jump over the cacti and keep running.',
                                buttonLabel: 'Start run',
                                hint: 'Tap or press Space to jump',
                                onPressed: game.startRun,
                              ),
                          pauseOverlayId: (context, game) =>
                              SprintStatusOverlay(
                                title: 'PAUSED',
                                message: 'Take a breath. Your run is waiting.',
                                buttonLabel: 'Resume',
                                hint: 'Tap or press P to continue',
                                onPressed: game.resume,
                              ),
                          gameOverOverlayId: (context, game) =>
                              GameOverOverlay(game: game),
                        },
                      ),
                    ),
                    Positioned(
                      top: 6,
                      right: 8,
                      child: Material(
                        color: const Color(0xFFE8DDFB),
                        shape: const CircleBorder(),
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: game.togglePause,
                          child: const SizedBox(
                            width: 48,
                            height: 48,
                            child: Icon(Icons.pause_rounded),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SprintStatusOverlay extends StatelessWidget {
  const SprintStatusOverlay({
    super.key,
    required this.title,
    required this.message,
    required this.buttonLabel,
    required this.hint,
    required this.onPressed,
  });

  final String title;
  final String message;
  final String buttonLabel;
  final String hint;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => _OverlayCard(
    title: title,
    body: message,
    buttonLabel: buttonLabel,
    hint: hint,
    onPressed: onPressed,
  );
}

class GameOverOverlay extends StatelessWidget {
  const GameOverOverlay({super.key, required this.game});

  final JurassicSprintGame game;

  @override
  Widget build(BuildContext context) {
    return _OverlayCard(
      title: 'RUN OVER',
      body: 'Score: ${game.score}    Best: ${game.bestScore}',
      buttonLabel: 'Run again',
      hint: 'Tap or press Space to restart',
      onPressed: game.restartAndStart,
    );
  }
}

class _OverlayCard extends StatelessWidget {
  const _OverlayCard({
    required this.title,
    required this.body,
    required this.buttonLabel,
    required this.hint,
    required this.onPressed,
  });

  final String title;
  final String body;
  final String buttonLabel;
  final String hint;
  final VoidCallback onPressed;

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
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(body),
                  const SizedBox(height: 18),
                  FilledButton.icon(
                    onPressed: onPressed,
                    icon: const Icon(Icons.replay),
                    label: Text(buttonLabel),
                  ),
                  const SizedBox(height: 8),
                  Text(hint),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
