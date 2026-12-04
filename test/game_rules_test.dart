import 'package:flutter_test/flutter_test.dart';
import 'package:jurassicsprint/game_rules.dart';

void main() {
  group('GameRules.clampPlayerX', () {
    test('keeps the player inside the left edge', () {
      expect(
        GameRules.clampPlayerX(-12, playerWidth: 100, gameWidth: 640),
        0,
      );
    });

    test('keeps the player fully inside the right edge', () {
      expect(
        GameRules.clampPlayerX(600, playerWidth: 100, gameWidth: 640),
        540,
      );
    });

    test('preserves a valid horizontal position', () {
      expect(
        GameRules.clampPlayerX(240, playerWidth: 100, gameWidth: 640),
        240,
      );
    });

    test('handles a game area narrower than the player', () {
      expect(
        GameRules.clampPlayerX(10, playerWidth: 100, gameWidth: 80),
        0,
      );
    });
  });
}
