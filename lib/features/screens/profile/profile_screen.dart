import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/config/app_colors.dart';
import '../../../app/config/app_routes.dart';
import '../../../core/services/firebase_service.dart';
import '../../../core/utils/localization_helper.dart';
import '../../../core/widgets/custom_card.dart';
import '../../providers/auth_provider.dart';
import '../../providers/locale_provider.dart';
import '../../models/result_model.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final firebaseService = context.watch<FirebaseService>();
    context.watch<LocaleProvider>();
    final user = authProvider.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: Text(LocalizationHelper.of(context, 'profile')),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.settings),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // User Header Card
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 46,
                    backgroundColor: AppColors.primary.withValues(alpha: 0.2),
                    child: Text(
                      user?.name.substring(0, 1).toUpperCase() ?? 'U',
                      style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: AppColors.primary),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    user?.name ?? 'Foydalanuvchi',
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    user?.email ?? '',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                  if (authProvider.isAdmin) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.purple.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'ADMINISTRATOR',
                        style: TextStyle(color: AppColors.primary, fontSize: 11, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 28),

            // Statistics Row
            Row(
              children: [
                Expanded(
                  child: CustomCard(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        const Icon(Icons.quiz, color: AppColors.primary, size: 28),
                        const SizedBox(height: 8),
                        Text(
                          '${user?.testsCount ?? 0}',
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 2),
                        Text(LocalizationHelper.of(context, 'tests_count'), style: const TextStyle(fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CustomCard(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        const Icon(Icons.stars, color: Colors.amber, size: 28),
                        const SizedBox(height: 8),
                        Text(
                          '${user?.totalScore ?? 0}',
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 2),
                        Text(LocalizationHelper.of(context, 'total_score'), style: const TextStyle(fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),

            // Admin Dashboard Link if Admin
            if (authProvider.isAdmin) ...[
              CustomCard(
                onTap: () => Navigator.pushNamed(context, AppRoutes.adminDashboard),
                padding: const EdgeInsets.all(16),
                backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                child: Row(
                  children: [
                    const Icon(Icons.admin_panel_settings, color: AppColors.primary),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        LocalizationHelper.of(context, 'go_to_admin'),
                        style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary),
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.primary),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                LocalizationHelper.of(context, 'results_history'),
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),

            FutureBuilder<List<ResultModel>>(
              future: firebaseService.getUserResults(user?.uid ?? ''),
              builder: (context, snapshot) {
                final results = snapshot.data ?? [];
                if (results.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Text(LocalizationHelper.of(context, 'no_tests_taken')),
                  );
                }
                return Column(
                  children: results.map((res) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10.0),
                      child: CustomCard(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  res.quizTitle,
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${res.correctAnswers}/${res.totalQuestions} ${LocalizationHelper.of(context, 'correct_answers').toLowerCase()} • ${res.percentage.toInt()}%',
                                  style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                                ),
                              ],
                            ),
                                Text(
                                  '+${res.score} ${LocalizationHelper.of(context, 'ball')}',
                                  style: const TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
            const SizedBox(height: 24),

            // Settings & Info Options
            CustomCard(
              onTap: () => Navigator.pushNamed(context, AppRoutes.info),
              child: Row(
                children: [
                  const Icon(Icons.info_outline),
                  const SizedBox(width: 16),
                  Expanded(child: Text(LocalizationHelper.of(context, 'about_app'))),
                  const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                ],
              ),
            ),
            const SizedBox(height: 10),
            CustomCard(
              onTap: () => Navigator.pushNamed(context, AppRoutes.contact),
              child: Row(
                children: [
                  const Icon(Icons.contact_support_outlined),
                  const SizedBox(width: 16),
                  Expanded(child: Text(LocalizationHelper.of(context, 'contact_support'))),
                  const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Logout Button
            OutlinedButton.icon(
              onPressed: () async {
                await authProvider.signOut();
                if (!context.mounted) return;
                Navigator.pushReplacementNamed(context, AppRoutes.signIn);
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.error,
                side: const BorderSide(color: AppColors.error),
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              icon: const Icon(Icons.logout),
              label: Text(LocalizationHelper.of(context, 'logout')),
            ),
          ],
        ),
      ),
    );
  }
}
