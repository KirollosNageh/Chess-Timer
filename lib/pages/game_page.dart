import 'package:chessclock/constants.dart';
import 'package:chessclock/logic/game_controller.dart';
import 'package:chessclock/pages/setting_page.dart';
import 'package:flutter/material.dart';

class GamePage extends StatefulWidget {
  GamePage({super.key});
  static const String id = 'game_page';

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  late GameController controller;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_initialized) return;

    final args = ModalRoute.of(context)!.settings.arguments as Map;
    print('ARGS = $args');

    final int minutes = args['minutes'];
    final int increment = args['increment'];

    controller = GameController(
      whiteTime: Duration(minutes: minutes),
      blackTime: Duration(minutes: minutes),
      increment: Duration(seconds: increment),
      startDelay: Duration(seconds: SettingPage.selectedDelay),
      onTick: () {
        if (!mounted) return;
        setState(() {});
      },
    );

    controller.startGame();
    _initialized = true;
  }

  void dispose() {
    controller.dispose(); // يوقف التايمر
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_initialized) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    if (controller.isWhiteTurn) {
                      setState(() {
                        controller.playerPressed();
                      });
                    }
                  },
                  child: Container(
                    color: controller.isWhiteTurn
                        ? Colors.white
                        : Colors.white.withOpacity(0.4),
                    child: Center(
                      child: Transform.rotate(
                        angle: 3.1416,
                        child: Text(
                          controller.whiteTime.inMinutes.toString().padLeft(
                                2,
                                '0',
                              ) +
                              ':' +
                              (controller.whiteTime.inSeconds % 60)
                                  .toString()
                                  .padLeft(2, '0'),
                          style: TextStyle(
                            fontSize: 52,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    if (!controller.isWhiteTurn) {
                      setState(() {
                        controller.playerPressed();
                      });
                    }
                  },
                  child: Container(
                    color: !controller.isWhiteTurn
                        ? Colors.black
                        : Colors.black.withOpacity(0.4),
                    child: Center(
                      child: Text(
                        controller.blackTime.inMinutes.toString().padLeft(
                              2,
                              '0',
                            ) +
                            ':' +
                            (controller.blackTime.inSeconds % 60)
                                .toString()
                                .padLeft(2, '0'),
                        style: TextStyle(
                          fontSize: 52,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Center(
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.background,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: IconButton(
                icon: Icon(
                  controller.isPaused ? Icons.play_arrow : Icons.pause,
                  size: 32,
                  color: Colors.white,
                ),
                onPressed: () {
                  setState(() {
                    controller.isPaused
                        ? controller.resume()
                        : controller.pause();
                  });
                },
              ),
            ),
          ),

          Positioned(
            top: 19,
            left: 16,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.background.withOpacity(0.6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Transform.rotate(
                angle: 3.1416,
                child: Text(
                  'Moves ${controller.moveCount}',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textLight,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 19,
            right: 16,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.background.withOpacity(0.6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Moves ${controller.moveCount}',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textLight,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),

          if (!controller.isStartingDelayFinished)
            Center(
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 20, horizontal: 40),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  controller.remainingStartDelay.inSeconds.toString(),
                  style: TextStyle(
                    fontSize: 48,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

          if (controller.isGameOver)
            Container(
              color: Colors.black.withOpacity(0.7),
              alignment: Alignment.center,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.flag, size: 60, color: Colors.redAccent),
                  SizedBox(height: 12),
                  Text(
                    controller.whiteTime == Duration.zero
                        ? 'Black won!'
                        : 'White won!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
