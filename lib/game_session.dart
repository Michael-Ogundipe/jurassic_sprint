enum SprintStatus { running, gameOver }

class GameSession {
  SprintStatus _status = SprintStatus.running;
  double _elapsedSeconds = 0;
  int _bestScore = 0;

  SprintStatus get status => _status;
  bool get isRunning => _status == SprintStatus.running;
  bool get isGameOver => _status == SprintStatus.gameOver;
  int get score => _elapsedSeconds.floor();
  int get bestScore => _bestScore;

  void advance(double dt) {
    if (isRunning && dt > 0) {
      _elapsedSeconds += dt;
    }
  }

  void endRun() {
    if (isGameOver) {
      return;
    }

    _status = SprintStatus.gameOver;
    if (score > _bestScore) {
      _bestScore = score;
    }
  }

  void restart() {
    _elapsedSeconds = 0;
    _status = SprintStatus.running;
  }
}
