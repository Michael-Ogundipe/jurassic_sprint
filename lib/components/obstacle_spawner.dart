import 'dart:math';

import 'package:flame/components.dart';

import '../main.dart';
import 'obstacle.dart';

class ObstacleSpawner extends Component with HasGameReference<MyGame> {

  double spawnTimer = 0;
  double spawnInterval = 2.0;
  final Random random = Random();


  @override
  void update(double dt) {
    super.update(dt);


      spawnTimer += dt;

      if (spawnTimer >= spawnInterval) {
        spawnTimer = 0;
        // Randomize spawn interval for variety
        spawnInterval = 1.5 + random.nextDouble() * 1.5; // 1.5 to 3 seconds

        // Spawn obstacle at right side of screen
        final obstacle = Obstacle(
          position: Vector2(game.size.x + 20, game.size.y - 10),
        );
        game.add(obstacle);
      }

  }
}