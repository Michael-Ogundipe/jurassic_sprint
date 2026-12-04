import 'dart:math';

class GameRules {
  static double obstacleSpeed(int score) => 300 + min(score, 40) * 5;

  static double spawnInterval(double randomUnit, int score) {
    final baseInterval = 1.5 + randomUnit.clamp(0.0, 1.0) * 1.5;
    return max(1.0, baseInterval - min(score, 40) * 0.025);
  }
}
