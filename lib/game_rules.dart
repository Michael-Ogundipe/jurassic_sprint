class GameRules {
  static double clampPlayerX(
    double x, {
    required double playerWidth,
    required double gameWidth,
  }) {
    final maxX = gameWidth - playerWidth;
    if (maxX <= 0) {
      return 0;
    }
    return x.clamp(0.0, maxX).toDouble();
  }
}
