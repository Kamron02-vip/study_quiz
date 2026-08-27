import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/config/app_colors.dart';
import '../../../app/config/app_routes.dart';
import '../../../core/services/firebase_service.dart';
import '../../../core/utils/localization_helper.dart';
import '../../../core/widgets/custom_card.dart';
import '../../../core/widgets/skeleton_loader.dart';
import '../../providers/locale_provider.dart';
import '../../providers/quiz_provider.dart';
import '../../models/category_model.dart';
import '../../models/quiz_model.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  String? _selectedCategoryId;

  @override
  Widget build(BuildContext context) {
    final firebaseService = context.watch<FirebaseService>();
    context.watch<LocaleProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(LocalizationHelper.of(context, 'categories')),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category Selector Filter Chips
            FutureBuilder<List<CategoryModel>>(
              future: firebaseService.getCategories(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const SkeletonLoader(width: double.infinity, height: 40);
                }
                final categories = snapshot.data!;
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      FilterChip(
                        label: Text(LocalizationHelper.of(context, 'all')),
                        selected: _selectedCategoryId == null,
                        onSelected: (selected) {
                          setState(() {
                            _selectedCategoryId = null;
                          });
                        },
                      ),
                      const SizedBox(width: 8),
                      ...categories.map((cat) {
                        final isSelected = _selectedCategoryId == cat.id;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: FilterChip(
                            label: Text(cat.title),
                            selected: isSelected,
                            onSelected: (selected) {
                              setState(() {
                                _selectedCategoryId = selected ? cat.id : null;
                              });
                            },
                          ),
                        );
                      }),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 16),

            // Filtered Quizzes List
            Expanded(
              child: FutureBuilder<List<QuizModel>>(
                future: firebaseService.getQuizzes(categoryId: _selectedCategoryId),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: SkeletonLoader(width: double.infinity, height: 100));
                  }
                  final quizzes = snapshot.data!;
                  if (quizzes.isEmpty) {
                    return Center(
                      child: Text(LocalizationHelper.of(context, 'no_quizzes')),
                    );
                  }
                  return ListView.builder(
                    itemCount: quizzes.length,
                    itemBuilder: (context, index) {
                      final quiz = quizzes[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: CustomCard(
                          onTap: () {
                            context.read<QuizProvider>().startQuiz(quiz);
                            Navigator.pushNamed(context, AppRoutes.quiz);
                          },
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: const Icon(Icons.school, color: AppColors.primary),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      quiz.title,
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      '${quiz.timerMinutes} min • ${quiz.questions.length} ${LocalizationHelper.of(context, 'question').toLowerCase()}',
                                      style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                                    ),
                                  ],
                                ),
                              ),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  minimumSize: const Size(80, 38),
                                  padding: const EdgeInsets.symmetric(horizontal: 12),
                                ),
                                onPressed: () {
                                  context.read<QuizProvider>().startQuiz(quiz);
                                  Navigator.pushNamed(context, AppRoutes.quiz);
                                },
                                child: Text(LocalizationHelper.of(context, 'start'), style: const TextStyle(fontSize: 12)),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
