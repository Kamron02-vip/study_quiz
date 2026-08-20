import 'package:flutter/material.dart';
import '../../../app/config/app_colors.dart';
import '../../../app/config/app_routes.dart';
import '../../../core/widgets/custom_card.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Panel'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                children: [
                  Icon(Icons.admin_panel_settings, color: Colors.white, size: 40),
                  SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Admin Boshqaruv Markazi',
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'kamronnm121007@gmail.com',
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            const Text(
              'Boshqaruv Bo\'limlari',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            CustomCard(
              onTap: () => Navigator.pushNamed(context, AppRoutes.autoQuizGenerator),
              backgroundColor: AppColors.primary.withOpacity(0.12),
              child: const ListTile(
                leading: Icon(Icons.auto_awesome, color: AppColors.primary),
                title: Text('⚡ Avto Test Generator (AI)'),
                subtitle: Text('Mavzu nomidan avtomatik 5 ta savol yaratish'),
                trailing: Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ),
            const SizedBox(height: 12),

            CustomCard(
              onTap: () => Navigator.pushNamed(context, AppRoutes.addQuiz),
              child: const ListTile(
                leading: Icon(Icons.add_task, color: AppColors.primary),
                title: Text('Qo\'lda Test Qo\'shish'),
                subtitle: Text('Savollar va variantlarni kiritish'),
                trailing: Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ),
            const SizedBox(height: 12),

            CustomCard(
              onTap: () => Navigator.pushNamed(context, AppRoutes.manageCategories),
              child: const ListTile(
                leading: Icon(Icons.category, color: AppColors.primary),
                title: Text('Fanlar va Kategoriyalarni Boshqarish'),
                subtitle: Text('Yangi fan qo\'shish yoki tahrirlash'),
                trailing: Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ),
            const SizedBox(height: 12),

            CustomCard(
              onTap: () => Navigator.pushNamed(context, AppRoutes.manageCarousel),
              child: const ListTile(
                leading: Icon(Icons.view_carousel, color: AppColors.primary),
                title: Text('Karusel va Bannerlarni Boshqarish'),
                subtitle: Text('Bosh sahifa slaydlarini almashtirish'),
                trailing: Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
