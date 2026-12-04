import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/services.dart';

import '../game_rules.dart';
import '../jurassic_sprint_game.dart';
import 'obstacle.dart';

class Player extends SpriteComponent
    with
        HasGameReference<JurassicSprintGame>,
        KeyboardHandler,
        CollisionCallbacks {
  Player() : super();

  double speed = 200;
  final Set<LogicalKeyboardKey> _keysPressed = {};

  double velocityY = 0;
  final double gravity = 800;
  final double jumpStrength = -400;
  double groundLevel = 0;
  bool isOnGround = true;

  @override
  Future<void> onLoad() async {
    sprite = await Sprite.load('optimized/dino.png');
    final imageAspectRatio = sprite!.image.width / sprite!.image.height;
    size = Vector2(100, 100 / imageAspectRatio);
    reset();
    add(
      RectangleHitbox.relative(
        Vector2(0.72, 0.76),
        parentSize: size,
        position: Vector2(size.x * 0.14, size.y * 0.16),
      ),
    );
  }

  void reset() {
    position = Vector2(32, game.groundY - size.y);
    groundLevel = position.y;
    velocityY = 0;
    isOnGround = true;
    _keysPressed.clear();
  }

  void jump() {
    if (game.isRunning && isOnGround) {
      velocityY = jumpStrength;
      isOnGround = false;
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (!game.isRunning) {
      return;
    }

    if (_keysPressed.contains(LogicalKeyboardKey.keyA)) {
      position.x -= speed * dt;
    }
    if (_keysPressed.contains(LogicalKeyboardKey.keyD)) {
      position.x += speed * dt;
    }

    velocityY += gravity * dt;
    position.y += velocityY * dt;

    if (position.y >= groundLevel) {
      position.y = groundLevel;
      velocityY = 0;
      isOnGround = true;
    } else {
      isOnGround = false;
    }

    position.x = GameRules.clampPlayerX(
      position.x,
      playerWidth: size.x,
      gameWidth: game.size.x,
    );
  }

  @override
  void onCollisionStart(
    Set<Vector2> intersectionPoints,
    PositionComponent other,
  ) {
    if (other is Obstacle) {
      game.endRun();
    }
    super.onCollisionStart(intersectionPoints, other);
  }

  @override
  bool onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    _keysPressed
      ..clear()
      ..addAll(keysPressed);

    final isJumpKey = event.logicalKey == LogicalKeyboardKey.space ||
        event.logicalKey == LogicalKeyboardKey.keyW ||
        event.logicalKey == LogicalKeyboardKey.enter;

    if (event is KeyDownEvent && isJumpKey) {
      if (game.isGameOver) {
        game.restart();
      } else {
        jump();
      }
    }

    return true;
  }
}
