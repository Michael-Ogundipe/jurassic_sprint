import 'package:flame/components.dart';
import 'package:flutter/services.dart';
import 'package:jurassicsprint/main.dart';

class Player extends SpriteComponent with HasGameReference<MyGame>, KeyboardHandler {
  Player() : super();

  double speed = 200;
  final Set<LogicalKeyboardKey> _keysPressed = {};

  // Jump variables
  double velocityY = 0;
  double gravity = 800;
  double jumpStrength = -400;
  double groundLevel = 0;
  bool isOnGround = true;

  @override
  Future<void> onLoad() async {
    sprite = await Sprite.load('dino.png');

    size = Vector2(100, 100);
    position = Vector2(0, game.size.y - size.y);

    groundLevel = position.y;
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Horizontal movement
    if (_keysPressed.contains(LogicalKeyboardKey.keyA)) {
      position.x -= speed * dt;
    }
    if (_keysPressed.contains(LogicalKeyboardKey.keyD)) {
      position.x += speed * dt;
    }

    // Apply gravity
    velocityY += gravity * dt;
    position.y += velocityY * dt;

    // Ground collision
    if (position.y >= groundLevel) {
      position.y = groundLevel;
      velocityY = 0;
      isOnGround = true;
    } else {
      isOnGround = false;
    }

    // Keep player within horizontal screen bounds
    position.x = position.x.clamp(size.x / 2, game.size.x - size.x / 2);
  }

  @override
  bool onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    _keysPressed.clear();
    _keysPressed.addAll(keysPressed);

    if (event is KeyDownEvent && isOnGround) {
      if (event.logicalKey == LogicalKeyboardKey.space || event.logicalKey == LogicalKeyboardKey.keyW) {
        velocityY = jumpStrength;
        isOnGround = false;
      }
    }

    return true;
  }
}




