import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';

import 'components/obstacle.dart';
import 'components/obstacle_spawner.dart';
import 'components/player.dart';
import 'game_session.dart';

const gameOverOverlayId = 'gameOver';

class JurassicSprintGame extends FlameGame
    with HasKeyboardHandlerComponents, HasCollisionDetection {
  JurassicSprintGame({int? randomSeed})
      : obstacleSpawner = ObstacleSpawner(seed: randomSeed);

  final GameSession session = GameSession();
  final Player player = Player();
  final ObstacleSpawner obstacleSpawner;
  final List<Obstacle> _obstacles = [];

  bool get isRunning => session.isRunning;
  bool get isGameOver => session.isGameOver;
  int get score => session.score;
  int get bestScore => session.bestScore;
  double get groundY => size.y * 0.92;

  @override
  Future<void> onLoad() async {
    final background = SpriteComponent()
      ..sprite = await loadSprite('optimized/bg.png')
      ..size = size;

    add(background);
    add(player);
    add(obstacleSpawner);
    add(ScoreDisplay());
    add(ControlsHint());
  }

  @override
  void update(double dt) {
    if (!isRunning) {
      return;
    }

    session.advance(dt);
    super.update(dt);
  }

  void handleTap() {
    if (isRunning) {
      player.jump();
    } else {
      restart();
    }
  }

  void endRun() {
    if (isGameOver) {
      return;
    }

    session.endRun();
    overlays.add(gameOverOverlayId);
  }

  void restart() {
    for (final obstacle in List<Obstacle>.of(_obstacles)) {
      obstacle.removeFromParent();
    }
    _obstacles.clear();

    session.restart();
    player.reset();
    obstacleSpawner.reset();
    overlays.remove(gameOverOverlayId);
  }

  void spawnObstacle(Obstacle obstacle) {
    _obstacles.add(obstacle);
    add(obstacle);
  }

  void forgetObstacle(Obstacle obstacle) {
    _obstacles.remove(obstacle);
  }
}

class ScoreDisplay extends TextComponent
    with HasGameReference<JurassicSprintGame> {
  ScoreDisplay()
      : super(
          text: 'SCORE 0000',
          position: Vector2(18, 14),
          textRenderer: TextPaint(
            style: const TextStyle(
              color: Color(0xFF263238),
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
        );

  int _lastScore = -1;

  @override
  void update(double dt) {
    super.update(dt);
    if (_lastScore != game.score) {
      _lastScore = game.score;
      text = 'SCORE ${game.score.toString().padLeft(4, '0')}';
    }
  }
}

class ControlsHint extends TextComponent
    with HasGameReference<JurassicSprintGame> {
  ControlsHint()
      : super(
          text: 'SPACE / TAP: JUMP     A / D: MOVE',
          textRenderer: TextPaint(
            style: const TextStyle(
              color: Color(0xFF37474F),
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        );

  @override
  Future<void> onLoad() async {
    position = Vector2(game.size.x - 290, 18);
  }
}
