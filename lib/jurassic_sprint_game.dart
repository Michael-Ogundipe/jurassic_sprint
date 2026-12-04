import 'dart:async';

import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'components/obstacle.dart';
import 'components/obstacle_spawner.dart';
import 'components/player.dart';
import 'game_session.dart';

const startOverlayId = 'start';
const pauseOverlayId = 'paused';
const gameOverOverlayId = 'gameOver';

class JurassicSprintGame extends FlameGame with HasCollisionDetection {
  JurassicSprintGame({int? randomSeed})
    : obstacleSpawner = ObstacleSpawner(seed: randomSeed);

  final GameSession session = GameSession();
  final Player player = Player();
  final ObstacleSpawner obstacleSpawner;
  final SharedPreferencesAsync _preferences = SharedPreferencesAsync();
  final List<Obstacle> _obstacles = [];

  bool get isReady => session.isReady;
  bool get isRunning => session.isRunning;
  bool get isPaused => session.isPaused;
  bool get isGameOver => session.isGameOver;
  int get score => session.score;
  int get bestScore => session.bestScore;
  double get groundY => size.y * 0.92;

  @override
  Future<void> onLoad() async {
    session.setBestScore(
      await _preferences.getInt('jurassic_sprint_best') ?? 0,
    );

    final background = SpriteComponent()
      ..sprite = await loadSprite('optimized/bg.png')
      ..size = size;

    add(background);
    add(player);
    add(obstacleSpawner);
    add(ScoreDisplay());
    add(ControlsHint());
    overlays.add(startOverlayId);
  }

  @override
  void update(double dt) {
    if (isRunning) session.advance(dt);
    super.update(dt);
  }

  void handleTap() {
    if (isReady) {
      startRun();
    } else if (isPaused) {
      resume();
    } else if (isGameOver) {
      restart();
      startRun();
    } else {
      player.jump();
    }
  }

  void startRun() {
    if (!isReady) return;
    session.start();
    overlays.remove(startOverlayId);
    player.reset();
  }

  void togglePause() {
    if (isRunning) {
      session.pause();
      overlays.add(pauseOverlayId);
    } else if (isPaused) {
      resume();
    }
  }

  void resume() {
    session.resume();
    overlays.remove(pauseOverlayId);
  }

  void handleKey(LogicalKeyboardKey key) {
    if (key == LogicalKeyboardKey.escape || key == LogicalKeyboardKey.keyP) {
      togglePause();
    } else if (key == LogicalKeyboardKey.space ||
        key == LogicalKeyboardKey.arrowUp) {
      handleTap();
    }
  }

  void endRun() {
    if (!isGameOver) {
      session.endRun();
      overlays.remove(pauseOverlayId);
      overlays.add(gameOverOverlayId);
      unawaited(_preferences.setInt('jurassic_sprint_best', bestScore));
    }
  }

  void restart() {
    for (final obstacle in List<Obstacle>.of(_obstacles)) {
      obstacle.removeFromParent();
    }
    _obstacles.clear();

    session.restart();
    player.reset();
    obstacleSpawner.reset();
    overlays
      ..remove(gameOverOverlayId)
      ..remove(pauseOverlayId)
      ..add(startOverlayId);
  }

  void restartAndStart() {
    restart();
    startRun();
  }

  void spawnObstacle(Obstacle obstacle) {
    _obstacles.add(obstacle);
    add(obstacle);
  }

  void forgetObstacle(Obstacle obstacle) => _obstacles.remove(obstacle);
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
        text: 'SPACE / TAP: JUMP     P / ESC: PAUSE',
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
    position = Vector2(game.size.x - 320, 18);
  }
}
