import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/config/app_colors.dart';
import '../../../app/config/app_routes.dart';
import '../../../core/services/firebase_service.dart';
import '../../../core/widgets/custom_card.dart';
import '../../providers/auth_provider.dart';
import '../../models/result_model.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final firebaseService = context.watch<FirebaseService>();
    final user = authProvider.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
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
                    backgroundColor: AppColors.primary.withOpacity(0.2),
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
                        color: Colors.purple.withOpacity(0.15),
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
                        const Text('Testlar Soni', style: TextStyle(fontSize: 12, color: Colors.grey)),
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
                        const Text('Umumiy Ball', style: TextStyle(fontSize: 12, color: Colors.grey)),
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
                backgroundColor: AppColors.primary.withOpacity(0.1),
                child: const Row(
                  children: [
                    Icon(Icons.admin_panel_settings, color: AppColors.primary),
                    SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        'Admin Panelga O\'tish',
                        style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary),
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.primary),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],

            // Results History Title
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Natijalar Tarixi',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),

            FutureBuilder<List<ResultModel>>(
              future: firebaseService.getUserResults(user?.uid ?? ''),
              builder: (context, snapshot) {
                final results = snapshot.data ?? [];
                if (results.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Text('Hozircha topshirilgan testlar yo\'q.'),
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
                                  '${res.correctAnswers}/${res.totalQuestions} to\'g\'ri • ${res.percentage.toInt()}%',
                                  style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                                ),
                              ],
                            ),
                            Text(
                              '+${res.score} ball',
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
              child: const Row(
                children: [
                  Icon(Icons.info_outline),
                  SizedBox(width: 16),
                  Expanded(child: Text('Ilova Haqida')),
                  Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                ],
              ),
            ),
            const SizedBox(height: 10),
            CustomCard(
              onTap: () => Navigator.pushNamed(context, AppRoutes.contact),
              child: const Row(
                children: [
                  Icon(Icons.contact_support_outlined),
                  SizedBox(width: 16),
                  Expanded(child: Text('Bog\'lanish & Qo\'llab-quvvatlash')),
                  Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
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
              label: const Text('Tizimdan Chiqish'),
            ),
          ],
        ),
      ),
    );
  }
}
