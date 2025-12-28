import 'package:chessclock/constants.dart';
import 'package:chessclock/pages/game_page.dart';
import 'package:chessclock/widgets/sized_box.dart';
import 'package:chessclock/widgets/type_button.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});
  static const String id = 'home_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 10,
        title: const Text('Chess Timer', style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.blackPlayer,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            onPressed: () {
              Navigator.pushNamed(context, 'setting_page');
            },
          ),
        ],
      ),

      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            Row(
              children: [
                SizedBoxToHome(),
                TypeButton(
                  typeText: 'Bullet',
                  duratioText: '1 + 0',
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      GamePage.id,
                      arguments: {'minutes': 1, 'increment': 0},
                    );
                  },
                ),
                SizedBoxToHome(),
                TypeButton(
                  typeText: 'Bullet',
                  duratioText: '2 + 1',
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      GamePage.id,
                      arguments: {'minutes': 2, 'increment': 1},
                    );
                  },
                ),
                SizedBoxToHome(),
                TypeButton(
                  typeText: 'Blitz',
                  duratioText: '3 + 0',
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      GamePage.id,
                      arguments: {'minutes': 3, 'increment': 0},
                    );
                  },
                ),
                SizedBoxToHome(),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                SizedBoxToHome(),
                TypeButton(
                  typeText: 'Blitz',
                  duratioText: '3 + 2',
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      GamePage.id,
                      arguments: {'minutes': 3, 'increment': 2},
                    );
                  },
                ),
                SizedBoxToHome(),
                TypeButton(
                  typeText: 'Blitz',
                  duratioText: '5 + 0',
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      GamePage.id,
                      arguments: {'minutes': 5, 'increment': 0},
                    );
                  },
                ),
                SizedBoxToHome(),
                TypeButton(
                  typeText: 'Blitz',
                  duratioText: '5 + 3',
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      GamePage.id,
                      arguments: {'minutes': 5, 'increment': 3},
                    );
                  },
                ),
                SizedBoxToHome(),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                SizedBoxToHome(),
                TypeButton(
                  typeText: 'Rapid',
                  duratioText: '10 + 0',
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      GamePage.id,
                      arguments: {'minutes': 10, 'increment': 0},
                    );
                  },
                ),
                SizedBoxToHome(),
                TypeButton(
                  typeText: 'Rapid',
                  duratioText: '10 + 5',
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      GamePage.id,
                      arguments: {'minutes': 10, 'increment': 5},
                    );
                  },
                ),
                SizedBoxToHome(),
                TypeButton(
                  typeText: 'Rapid',
                  duratioText: '15 + 0',
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      GamePage.id,
                      arguments: {'minutes': 15, 'increment': 0},
                    );
                  },
                ),
                SizedBoxToHome(),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                SizedBoxToHome(),
                TypeButton(
                  typeText: 'Classical',
                  duratioText: '30 + 0',
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      GamePage.id,
                      arguments: {'minutes': 30, 'increment': 0},
                    );
                  },
                ),
                SizedBoxToHome(),
                TypeButton(
                  typeText: 'Classical',
                  duratioText: '30 + 20',
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      GamePage.id,
                      arguments: {'minutes': 30, 'increment': 20},
                    );
                  },
                ),
                SizedBoxToHome(),
                TypeButton(
                  typeText: 'Custom',
                  duratioText: "",
                  onTap: () {
                    Navigator.pushNamed(context, 'custom_time_page');
                  },
                ),
                SizedBoxToHome(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
