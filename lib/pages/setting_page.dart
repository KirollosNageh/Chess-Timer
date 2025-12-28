import 'package:chessclock/constants.dart';
import 'package:flutter/material.dart';

class SettingPage extends StatefulWidget {
  SettingPage({super.key});
  static const String id = 'setting_page';

  // 👇 Static value علشان نستخدمها في أي صفحة
  static int selectedDelay = 5;

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings', style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.blackPlayer,
        centerTitle: true,
        elevation: 10,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            Text(
              'Delay before start',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.blackPlayer,
              ),
            ),

            const SizedBox(height: 12),

            _buildRadio(0, 'No delay'),
            _buildRadio(3, '3 seconds'),
            _buildRadio(5, '5 seconds'),
            _buildRadio(10, '10 seconds'),
          ],
        ),
      ),
    );
  }

  Widget _buildRadio(int value, String title) {
    return RadioListTile<int>(
      visualDensity: VisualDensity.compact, // 👈 يقلل الارتفاع
      contentPadding: EdgeInsets.zero, // 👈 يشيل المسافات الجانبية
      activeColor: AppColors.blackPlayer,
      title: Text(
        title,
        style: TextStyle(color: AppColors.blackPlayer, fontSize: 18),
      ),
      value: value,
      groupValue: SettingPage.selectedDelay,
      onChanged: (val) {
        setState(() {
          SettingPage.selectedDelay = val!;
        });
      },
    );
  }
}
