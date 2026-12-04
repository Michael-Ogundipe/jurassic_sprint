import 'package:flutter_test/flutter_test.dart';
import 'package:jurassicsprint/game_session.dart';

void main() {
  group('GameSession', () {
    test('score tracks whole seconds survived', () {
      final session = GameSession();
      session.start();

      session.advance(2.4);

      expect(session.score, 2);
      expect(session.isRunning, isTrue);
    });

    test('score freezes when the run ends', () {
      final session = GameSession();
      session.start();
      session.advance(5.2);
      session.endRun();

      session.advance(10);

      expect(session.isGameOver, isTrue);
      expect(session.score, 5);
      expect(session.bestScore, 5);
    });

    test('restart resets the run and keeps the best score', () {
      final session = GameSession();
      session.start();
      session.advance(8);
      session.endRun();

      session.restart();
      session.start();
      session.advance(3.1);

      expect(session.isRunning, isTrue);
      expect(session.score, 3);
      expect(session.bestScore, 8);
    });

    test('pause freezes the run and resume continues it', () {
      final session = GameSession()..start();
      session.advance(2.2);
      session.pause();
      session.advance(10);

      expect(session.isPaused, isTrue);
      expect(session.score, 2);

      session.resume();
      session.advance(1.1);
      expect(session.isRunning, isTrue);
      expect(session.score, 3);
    });

    test('ending a run more than once does not change the result', () {
      final session = GameSession();
      session.start();
      session.advance(4);
      session.endRun();
      session.advance(3);
      session.endRun();

      expect(session.score, 4);
      expect(session.bestScore, 4);
    });
  });
}
