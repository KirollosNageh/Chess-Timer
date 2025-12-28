import 'package:chessclock/pages/custom_time_page.dart';
import 'package:chessclock/pages/game_page.dart';
import 'package:chessclock/pages/home_page.dart';
import 'package:chessclock/pages/setting_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(ChessTimer());
}

class ChessTimer extends StatelessWidget {
  const ChessTimer({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: HomePage.id,
      routes: {
        HomePage.id: (context) => HomePage(),
        GamePage.id: (context) => GamePage(),
        SettingPage.id: (context) => SettingPage(),
        CustomTimePage.id: (context) => CustomTimePage(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
