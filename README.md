# jurassicsprint

A new Flutter project.


Step 1: 
Creating a flutter project

```bash
flutter create game_name --empty 
```

Step 2:
- Add flame dependency to pubspec.yaml
- Add assets folder and images
- Image asset link: https://shorturl.at/c2LIp
```yaml
dependencies:
  flame: ^ current_version

flutter:
    assets:
      - assets/images/

```

Step 3:
Update main.dart to run the game

```dart
void main() {
  final myGame = FlameGame();
  runApp(GameWidget(game: MyGame()));
}

```
Step 4: Update MyGame class and add the world. 

```dart
 @override
  Future<void> onLoad() async {
    final bg = SpriteComponent()
      ..sprite = await loadSprite('bg.png')
      ..size = size;

    add(bg);

  }
```

Step 5: Adding the Player Component

```dart
class Player extends SpriteComponent with HasGameReference<MyGame>, KeyboardHandler {
  Player() : super();
  
  @override
  Future<void> onLoad() async {
    sprite = await Sprite.load('dino.png');

    size = Vector2(100, 100);
    position = Vector2(0, game.size.y - size.y);
    
  }

}
```


After adding a player to the game, we now add the jumping effect with gravity.

```dart
 double speed = 200;
  final Set<LogicalKeyboardKey> _keysPressed = {};

  // Jump variables
  double velocityY = 0; // The player's vertical speed
  double gravity = 800; // The downward pull (force of gravity)
  double jumpStrength = -400; // The initial upward force when jumping
  double groundLevel = 0; // The Y position of the ground
  bool isOnGround = true; // To check if the player is on the ground
  
  
```

Next add update the onLoad with the ground level property.

```dart
 groundLevel = position.y; // Set ground level to the initial Y position of the player
```

Add the update method to update the player position based on gravity and jumping. 


```dart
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
```

Next, we will add the onKeyEvent method to handle jumping and horizontal movement from the keyboard.

```dart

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
```

## Adding Obstacle to the Game

Now that we have the player jumping, let's add some obstacles for the player to jump over.

Create a new file `obstacle.dart` in the `lib/components` directory.

```dart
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
```
// add the obstacle to the game

Next step, add the obstacle spawner. 

```dart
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
```