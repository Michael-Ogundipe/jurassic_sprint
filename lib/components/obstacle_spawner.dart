import 'dart:math';

import 'package:flame/components.dart';

import '../jurassic_sprint_game.dart';
import 'obstacle.dart';

class ObstacleSpawner extends Component
    with HasGameReference<JurassicSprintGame> {
  ObstacleSpawner({int? seed}) : _random = Random(seed);

  final Random _random;
  double _spawnTimer = 0;
  double _spawnInterval = 2;

  void reset() {
    _spawnTimer = 0;
    _spawnInterval = 2;
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (!game.isRunning) {
      return;
    }

    _spawnTimer += dt;
    if (_spawnTimer < _spawnInterval) {
      return;
    }

    _spawnTimer = 0;
    _spawnInterval = 1.5 + _random.nextDouble() * 1.5;
    game.spawnObstacle(
      Obstacle(
        position: Vector2(game.size.x + 20, game.groundY),
      ),
    );
  }
}
