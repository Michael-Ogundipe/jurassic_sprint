# jurassicsprint

A new Flutter project.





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