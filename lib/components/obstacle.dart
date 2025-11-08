import 'package:flame/components.dart';
import 'package:jurassicsprint/main.dart';

class Obstacle extends SpriteComponent with HasGameReference<MyGame> {

  double speed = 300; // pixels/sec - how fast obstacles move left

  Obstacle({required Vector2 position})
      : super(
    size: Vector2(40, 60),
    position: position,
    anchor: Anchor.bottomCenter,
  );

  @override
  Future<void> onLoad() async {
    sprite = await Sprite.load('cactus.png');
  }


  @override
  void update(double dt) {
    super.update(dt);

    // Move obstacle to the left
    position.x -= speed * dt;

    // Remove obstacle when it goes off screen
    if (position.x < -size.x) {
      removeFromParent();
    }


  }

}
