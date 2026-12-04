enum SprintStatus { ready, running, paused, gameOver }

class GameSession {
  SprintStatus _status = SprintStatus.ready;
  double _elapsedSeconds = 0;
  int _bestScore = 0;

  SprintStatus get status => _status;
  bool get isReady => _status == SprintStatus.ready;
  bool get isRunning => _status == SprintStatus.running;
  bool get isPaused => _status == SprintStatus.paused;
  bool get isGameOver => _status == SprintStatus.gameOver;
  int get score => _elapsedSeconds.floor();
  int get bestScore => _bestScore;

  void setBestScore(int score) {
    if (score > _bestScore) _bestScore = score;
  }

  void start() {
    if (isReady) _status = SprintStatus.running;
  }

  void pause() {
    if (isRunning) _status = SprintStatus.paused;
  }

  void resume() {
    if (isPaused) _status = SprintStatus.running;
  }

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
    _status = SprintStatus.ready;
  }
}
