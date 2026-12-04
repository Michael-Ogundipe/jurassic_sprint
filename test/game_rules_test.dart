import 'package:flutter_test/flutter_test.dart';
import 'package:jurassicsprint/game_rules.dart';

void main() {
  group('GameRules difficulty', () {
    test('obstacles get faster as score increases, up to a cap', () {
      expect(
        GameRules.obstacleSpeed(20),
        greaterThan(GameRules.obstacleSpeed(0)),
      );
      expect(GameRules.obstacleSpeed(100), GameRules.obstacleSpeed(40));
    });

    test('spawn interval shrinks with score but stays playable', () {
      expect(
        GameRules.spawnInterval(0.5, 20),
        lessThan(GameRules.spawnInterval(0.5, 0)),
      );
      expect(GameRules.spawnInterval(0, 100), 1.0);
      expect(GameRules.spawnInterval(1, 0), 3.0);
    });
  });
}
