import 'package:chessclock/constants.dart';
import 'package:flutter/material.dart';

class TypeButton extends StatelessWidget {
  TypeButton({
    super.key,
    required this.typeText,
    required this.duratioText,
    required this.onTap,
  });
  final String typeText;
  final String duratioText;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          onTap();
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: AppColors.background,
          ),
          height: 70,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  duratioText,
                  style: TextStyle(color: Colors.white, fontSize: 22),
                ),
                Text(
                  typeText,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
