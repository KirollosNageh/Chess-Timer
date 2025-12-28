import 'dart:async';
import 'dart:ui';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

class GameController {
  Timer? _timer;

  int moveCount = 0;

  Duration whiteTime;
  Duration blackTime;

  bool isWhiteTurn = true;
  bool isGameOver = false;
  bool _isDisposed = false;
  bool isPaused = false;

  final Duration increment;
  final VoidCallback onTick;
  final Duration startDelay;

  final AudioPlayer _player = AudioPlayer();

  Duration remainingStartDelay;
  bool isStartingDelayFinished = false;

  GameController({
    required this.whiteTime,
    required this.blackTime,
    required this.increment,
    required this.onTick,
    required this.startDelay,
  }) : remainingStartDelay = startDelay {
    final AudioPlayer _player = AudioPlayer();
  }

  void startGame() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (isGameOver || isPaused || _isDisposed) return;

      // ⏳ Delay البداية
      if (!isStartingDelayFinished) {
        remainingStartDelay -= const Duration(seconds: 1);

        if (remainingStartDelay.inSeconds <= 0) {
          isStartingDelayFinished = true;
        }

        onTick();
        return;
      }

      // ♟️ اللعب
      if (isWhiteTurn) {
        whiteTime -= const Duration(seconds: 1);
        if (whiteTime.inSeconds <= 0) {
          whiteTime = Duration.zero;
          isGameOver = true;
          _timer?.cancel();
        }
      } else {
        blackTime -= const Duration(seconds: 1);
        if (blackTime.inSeconds <= 0) {
          blackTime = Duration.zero;
          isGameOver = true;
          _timer?.cancel();
        }
      }

      onTick();
    });
  }

  void playerPressed() {
    if (isGameOver || !isStartingDelayFinished || _isDisposed) return;

    _timer?.cancel();

    if (isWhiteTurn) {
      whiteTime += increment;
    } else {
      blackTime += increment;
    }

    _playMoveSound();

    moveCount++;

    isWhiteTurn = !isWhiteTurn;
    startGame();
  }

  void _playMoveSound() async {
    if (_isDisposed) return;

    try {
      await _player.stop();
      await _player.play(AssetSource('sounds/click.wav'), volume: 1.0);
    } catch (e) {
      debugPrint('Sound error: $e');
    }
  }

  void pause() {
    isPaused = true;
  }

  void resume() {
    isPaused = false;
  }

  void dispose() {
    _isDisposed = true;
    _timer?.cancel();
    _player.dispose();
  }
}

// import 'dart:async';
// import 'dart:ui';

// import 'package:audioplayers/audioplayers.dart';

// class GameController {
//   Timer? _timer;

//   Duration whiteTime;
//   Duration blackTime;

//   bool isWhiteTurn = true;
//   bool isGameOver = false;
//   bool _isDisposed = false;
//   bool isPaused = false;

//   final Duration increment;
//   final VoidCallback onTick; // 👈 جديد
//   final Duration startDelay;
//   final AudioPlayer _player = AudioPlayer();

//   Duration remainingStartDelay;
//   bool isStartingDelayFinished = false;

//   GameController({
//     required this.whiteTime,
//     required this.blackTime,
//     required this.increment,
//     required this.onTick,
//     required this.startDelay,
//   }) : remainingStartDelay = startDelay;

//   void startGame() {
//     _timer?.cancel();

//     _timer = Timer.periodic(Duration(seconds: 1), (_) {
//       if (isGameOver || isPaused) return;

//       // 🔔 1️⃣ Delay البداية (مرة واحدة بس)
//       if (!isStartingDelayFinished) {
//         remainingStartDelay -= Duration(seconds: 1);

//         if (remainingStartDelay.inSeconds <= 0) {
//           isStartingDelayFinished = true;
//         }
//         if (_isDisposed) return;
//         onTick();
//         return; // ⛔ لا تخصم وقت لاعبين
//       }

//       // 🔔 2️⃣ اللعب الطبيعي
//       if (isWhiteTurn) {
//         whiteTime -= Duration(seconds: 1);
//         if (whiteTime.inSeconds <= 0) {
//           whiteTime = Duration.zero;
//           isGameOver = true;
//           _timer?.cancel();
//         }
//       } else {
//         blackTime -= Duration(seconds: 1);
//         if (blackTime.inSeconds <= 0) {
//           blackTime = Duration.zero;
//           isGameOver = true;
//           _timer?.cancel();
//         }
//       }

//       onTick();
//     });
//   }

//   void playerPressed() {
//     if (isGameOver || !isStartingDelayFinished) return;

//     _timer?.cancel();

//     if (isWhiteTurn) {
//       whiteTime += increment;
//     } else {
//       blackTime += increment;
//     }

//     // 🔊 صوت النقلة
//     _playMoveSound();

//     isWhiteTurn = !isWhiteTurn;
//     startGame();
//   }

//   void dispose() {
//     _isDisposed = true;
//     _timer?.cancel();
//     _player.dispose(); // 🔥 مهم
//   }

//   void pause() {
//     isPaused = true;
//   }

//   void resume() {
//     isPaused = false;
//   }

//   void _playMoveSound() {
//     _player.play(AssetSource('sounds/move.wav'));
//   }
// }
