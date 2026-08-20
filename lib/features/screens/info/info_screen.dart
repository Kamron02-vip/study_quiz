import 'package:flutter/material.dart';
import '../../../app/config/app_colors.dart';

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ilova Haqida')),
      body: const Padding(
        padding: EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Icon(Icons.quiz_rounded, size: 72, color: AppColors.primary),
            ),
            SizedBox(height: 16),
            Center(
              child: Text(
                'StudyQuiz v1.0.0',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 24),
            Text(
              'StudyQuiz — bu ta\'lim sohasidagi bilimlaringizni sinash, rivojlantirish va yangi natijalarga erishish uchun mo\'ljallangan zamonaviy interaktiv platformadir.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            SizedBox(height: 16),
            Text(
              'Xususiyatlari:\n• 100+ saralangan testlar\n• Online va Offline qo\'llab-quvvatlash\n• Admin panel va Karusel yangiliklari\n• Ko\'p tillilik (UZ, RU, EN)\n• Tungi va Kunduzgi rejimlar',
              style: TextStyle(fontSize: 15, height: 1.6),
            ),
          ],
        ),
      ),
    );
  }
}
