import 'package:flame/components.dart';
import 'package:flame/flame.dart';
import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flutter/material.dart';
import 'package:jurassicsprint/components/obstacle.dart';

import 'components/obstacle_spawner.dart';
import 'components/player.dart';

void main() {
  runApp(GameWidget(game: MyGame()));
}

class MyGame extends FlameGame with HasKeyboardHandlerComponents, HasGameReference {
  MyGame() : super();

  final  _player = Player();
  final  obstacleSpawner = ObstacleSpawner();

  @override
  Future<void> onLoad() async {
    final bg = SpriteComponent()
      ..sprite = await loadSprite('bg.png')
      ..size = size;

    add(bg);
    add(_player);
    add(obstacleSpawner);
    //add(Obstacle(position: Vector2(game.size.x + 20, game.size.y - 10)));

  }
}
