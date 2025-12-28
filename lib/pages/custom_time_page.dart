import 'package:chessclock/constants.dart';
import 'package:chessclock/pages/game_page.dart';
import 'package:flutter/material.dart';

class CustomTimePage extends StatelessWidget {
  CustomTimePage({super.key});
  static const String id = 'custom_time_page';
  int timePerPlayer = 5;
  int incrementPerPlayer = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Custom Time', style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.blackPlayer,
        centerTitle: true,
        elevation: 10,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 30),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Time to each player',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.background,
                ),
              ),
              TextField(
                onChanged: (value) {
                  timePerPlayer = int.parse(value);
                },
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: AppColors.blackPlayer),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  hintText: 'Enter minutes',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: AppColors.blackPlayer),
                  ),
                ),
              ),
              SizedBox(height: 40),
              Text(
                'increment time per move',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.background,
                ),
              ),
              TextField(
                onChanged: (value) {
                  incrementPerPlayer = int.parse(value);
                },
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: AppColors.blackPlayer),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  hintText: 'Enter minutes',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: AppColors.blackPlayer),
                  ),
                ),
              ),
              SizedBox(height: 40),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.background,
                  padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    GamePage.id,
                    arguments: {
                      'minutes': timePerPlayer,
                      'increment': incrementPerPlayer,
                    },
                  );
                },
                child: Text(
                  'Start Game',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
