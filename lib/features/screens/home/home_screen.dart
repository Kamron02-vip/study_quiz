import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/config/app_colors.dart';
import '../../../app/config/app_routes.dart';
import '../../../core/services/firebase_service.dart';
import '../../../core/widgets/custom_card.dart';
import '../../../core/widgets/skeleton_loader.dart';
import '../../../core/widgets/fast_language_selector.dart';
import '../../../core/widgets/comments_section_widget.dart';
import '../../../core/utils/localization_helper.dart';
import '../../providers/auth_provider.dart';
import '../../providers/locale_provider.dart';
import '../../providers/quiz_provider.dart';
import '../../models/carousel_model.dart';
import '../../models/category_model.dart';
import '../../models/quiz_model.dart';
import '../../models/news_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _carouselController = PageController();
  int _carouselIndex = 0;

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final firebaseService = context.watch<FirebaseService>();
    context.watch<LocaleProvider>();

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: AppColors.primary.withValues(alpha: 0.2),
              child: Text(
                authProvider.currentUser?.name.substring(0, 1).toUpperCase() ?? 'U',
                style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${LocalizationHelper.of(context, 'greeting')}, ${authProvider.currentUser?.name ?? LocalizationHelper.of(context, 'user_default')} 👋',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  LocalizationHelper.of(context, 'study_today'),
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
          ],
        ),
        actions: [
          const FastLanguageSelector(),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.settings);
            },
          ),
          if (authProvider.isAdmin)
            IconButton(
              icon: const Icon(Icons.admin_panel_settings_rounded, color: AppColors.primary),
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.adminDashboard);
              },
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Launcher Card
            CustomCard(
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.search);
              },
              backgroundColor: Theme.of(context).brightness == Brightness.dark
                  ? AppColors.darkCard
                  : Colors.grey.shade100,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  const Icon(Icons.search, color: Colors.grey),
                  const SizedBox(width: 12),
                  Text(
                    LocalizationHelper.of(context, 'search_placeholder'),
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // AI Auto Test Generator Launcher Card
            CustomCard(
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.autoQuizGenerator);
              },
              backgroundColor: AppColors.primary.withValues(alpha: 0.12),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  const Icon(Icons.auto_awesome, color: AppColors.primary, size: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '⚡ ${LocalizationHelper.of(context, 'auto_quiz_title')}',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.primary),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          LocalizationHelper.of(context, 'auto_quiz_desc'),
                          style: const TextStyle(fontSize: 11, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.primary),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Carousel Section
            FutureBuilder<List<CarouselModel>>(
              future: firebaseService.getCarousels(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const SkeletonLoader(width: double.infinity, height: 160);
                }
                final items = snapshot.data!;
                return Column(
                  children: [
                    SizedBox(
                      height: 160,
                      child: PageView.builder(
                        controller: _carouselController,
                        onPageChanged: (index) {
                          setState(() {
                            _carouselIndex = index;
                          });
                        },
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final item = items[index];
                          return Container(
                            margin: const EdgeInsets.only(right: 8),
                            decoration: BoxDecoration(
                              gradient: AppColors.cardGradient,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.white24,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    LocalizationHelper.of(context, 'carousel_badge'),
                                    style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  item.title,
                                  style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item.subtitle,
                                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        items.length,
                        (index) => Container(
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          height: 6,
                          width: _carouselIndex == index ? 18 : 6,
                          decoration: BoxDecoration(
                            color: _carouselIndex == index ? AppColors.primary : Colors.grey.shade400,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 28),

            // Categories Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LocalizationHelper.of(context, 'categories'),
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.category);
                  },
                  child: Text(LocalizationHelper.of(context, 'all')),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Categories Horizontal List
            FutureBuilder<List<CategoryModel>>(
              future: firebaseService.getCategories(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Row(
                    children: [
                      SkeletonLoader(width: 100, height: 90),
                      SizedBox(width: 12),
                      SkeletonLoader(width: 100, height: 90),
                    ],
                  );
                }
                final categories = snapshot.data!;
                return SizedBox(
                  height: 100,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final cat = categories[index];
                      return Container(
                        width: 110,
                        margin: const EdgeInsets.only(right: 12),
                        child: CustomCard(
                          onTap: () {
                            Navigator.pushNamed(context, AppRoutes.category);
                          },
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                _getCategoryIcon(cat.iconName),
                                color: AppColors.primary,
                                size: 28,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                cat.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
            const SizedBox(height: 28),

            // Quizzes Section
            Text(
              LocalizationHelper.of(context, 'recommended_quizzes'),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            FutureBuilder<List<QuizModel>>(
              future: firebaseService.getQuizzes(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Column(
                    children: [
                      SkeletonLoader(width: double.infinity, height: 80),
                      SizedBox(height: 12),
                      SkeletonLoader(width: double.infinity, height: 80),
                    ],
                  );
                }
                final quizzes = snapshot.data!;
                return Column(
                  children: quizzes.map((quiz) {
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
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(Icons.quiz, color: AppColors.primary),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    quiz.title,
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      const Icon(Icons.timer_outlined, size: 14, color: Colors.grey),
                                      const SizedBox(width: 4),
                                      Text(
                                        '${quiz.timerMinutes} ${LocalizationHelper.of(context, 'min')}',
                                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                                      ),
                                      const SizedBox(width: 12),
                                      const Icon(Icons.format_list_numbered, size: 14, color: Colors.grey),
                                      const SizedBox(width: 4),
                                      Text(
                                        '${quiz.questions.length} ${LocalizationHelper.of(context, 'question')}',
                                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.grey),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
            const SizedBox(height: 28),

            // News & Blogs Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LocalizationHelper.of(context, 'news_and_blogs'),
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.news);
                  },
                  child: Text(LocalizationHelper.of(context, 'all')),
                ),
              ],
            ),
            const SizedBox(height: 12),

            FutureBuilder<List<NewsModel>>(
              future: firebaseService.getNews(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const SizedBox();
                final news = snapshot.data!;
                return Column(
                  children: news.map((item) {
                    return CustomCard(
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.newsDetail, arguments: item);
                      },
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          Container(
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                              color: Colors.purple.shade100,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.newspaper_rounded, color: AppColors.primary),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item.description,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                );
              },
            ),
            const SizedBox(height: 28),

            // Comments & Sharhlar Section
            const CommentsSectionWidget(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String name) {
    switch (name) {
      case 'language':
        return Icons.language_rounded;
      case 'computer':
        return Icons.computer_rounded;
      case 'science':
        return Icons.science_rounded;
      default:
        return Icons.calculate_rounded;
    }
  }
}
