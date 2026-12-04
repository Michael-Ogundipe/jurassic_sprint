import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'dart:math';

import '../jurassic_sprint_game.dart';
import 'obstacle.dart';
import 'jump_dust.dart';

class Player extends SpriteComponent
    with HasGameReference<JurassicSprintGame>, CollisionCallbacks {
  Player() : super(anchor: Anchor.bottomLeft);

  double velocityY = 0;
  final double gravity = 800;
  final double jumpStrength = -400;
  double groundLevel = 0;
  bool isOnGround = true;
  double _runTime = 0;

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
    position = Vector2(32, game.groundY);
    groundLevel = game.groundY;
    velocityY = 0;
    isOnGround = true;
    angle = 0;
    scale = Vector2.all(1);
  }

  void jump() {
    if (game.isRunning && isOnGround) {
      velocityY = jumpStrength;
      isOnGround = false;
      game.add(JumpDust(position: Vector2(position.x + 38, position.y - 4)));
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (!game.isRunning) {
      return;
    }

    _runTime += dt;
    if (isOnGround) {
      angle = sin(_runTime * 18) * 0.025;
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
}
