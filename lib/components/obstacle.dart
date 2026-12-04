import 'package:flame/collisions.dart';
import 'package:flame/components.dart';

import '../jurassic_sprint_game.dart';
import '../game_rules.dart';

class Obstacle extends SpriteComponent
    with HasGameReference<JurassicSprintGame>, CollisionCallbacks {
  Obstacle({required Vector2 position})
    : super(
        size: Vector2(50, 50),
        position: position,
        anchor: Anchor.bottomCenter,
      );

  @override
  Future<void> onLoad() async {
    sprite = await Sprite.load('optimized/cactus.png');
    final imageAspectRatio = sprite!.image.width / sprite!.image.height;
    size = Vector2(50, 50 / imageAspectRatio);
    add(
      RectangleHitbox.relative(
        Vector2(0.72, 0.8),
        parentSize: size,
        position: Vector2(size.x * 0.14, size.y * 0.1),
        collisionType: CollisionType.passive,
      ),
    );
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (!game.isRunning) {
      return;
    }

    position.x -= GameRules.obstacleSpeed(game.score) * dt;
    if (position.x < -size.x) {
      removeFromParent();
    }
  }

  @override
  void onRemove() {
    game.forgetObstacle(this);
    super.onRemove();
  }
}
