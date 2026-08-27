import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/config/app_colors.dart';
import '../../../app/config/app_routes.dart';
import '../../../core/utils/localization_helper.dart';
import '../../../core/widgets/custom_card.dart';
import '../../providers/locale_provider.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.watch<LocaleProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text(LocalizationHelper.of(context, 'admin_panel')),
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
              child: Row(
                children: [
                  const Icon(Icons.admin_panel_settings, color: Colors.white, size: 40),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        LocalizationHelper.of(context, 'admin_center'),
                        style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'kamronnm121007@gmail.com',
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            Text(
              LocalizationHelper.of(context, 'manage_sections'),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            CustomCard(
              onTap: () => Navigator.pushNamed(context, AppRoutes.autoQuizGenerator),
              backgroundColor: AppColors.primary.withValues(alpha: 0.12),
              child: ListTile(
                leading: const Icon(Icons.auto_awesome, color: AppColors.primary),
                title: Text('⚡ ${LocalizationHelper.of(context, 'auto_quiz_title')}'),
                subtitle: Text(LocalizationHelper.of(context, 'admin_auto_quiz_desc')),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ),
            const SizedBox(height: 12),

            CustomCard(
              onTap: () => Navigator.pushNamed(context, AppRoutes.addQuiz),
              child: ListTile(
                leading: const Icon(Icons.add_task, color: AppColors.primary),
                title: Text(LocalizationHelper.of(context, 'admin_manual_quiz')),
                subtitle: Text(LocalizationHelper.of(context, 'admin_manual_quiz_desc')),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ),
            const SizedBox(height: 12),

            CustomCard(
              onTap: () => Navigator.pushNamed(context, AppRoutes.manageCategories),
              child: ListTile(
                leading: const Icon(Icons.category, color: AppColors.primary),
                title: Text(LocalizationHelper.of(context, 'admin_manage_categories')),
                subtitle: Text(LocalizationHelper.of(context, 'admin_manage_categories_desc')),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ),
            const SizedBox(height: 12),

            CustomCard(
              onTap: () => Navigator.pushNamed(context, AppRoutes.manageCarousel),
              child: ListTile(
                leading: const Icon(Icons.view_carousel, color: AppColors.primary),
                title: Text(LocalizationHelper.of(context, 'admin_manage_carousel')),
                subtitle: Text(LocalizationHelper.of(context, 'admin_manage_carousel_desc')),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
