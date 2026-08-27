import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/config/app_colors.dart';
import '../../../app/config/app_routes.dart';
import '../../../core/services/preferences_service.dart';
import '../../../core/utils/localization_helper.dart';
import '../../providers/locale_provider.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  Future<void> _finishIntro() async {
    final prefs = context.read<PreferencesService>();
    await prefs.setFirstTimeCompleted();
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, AppRoutes.signIn);
  }

  @override
  Widget build(BuildContext context) {
    context.watch<LocaleProvider>();

    final List<Map<String, String>> pages = [
      {
        'title': LocalizationHelper.of(context, 'intro_1_title'),
        'desc': LocalizationHelper.of(context, 'intro_1_desc'),
        'icon': 'school_rounded',
      },
      {
        'title': LocalizationHelper.of(context, 'intro_2_title'),
        'desc': LocalizationHelper.of(context, 'intro_2_desc'),
        'icon': 'analytics_rounded',
      },
      {
        'title': LocalizationHelper.of(context, 'intro_3_title'),
        'desc': LocalizationHelper.of(context, 'intro_3_desc'),
        'icon': 'campaign_rounded',
      },
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar: Skip button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: _finishIntro,
                  child: Text(
                    LocalizationHelper.of(context, 'skip'),
                    style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
            // PageView Slider
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: pages.length,
                itemBuilder: (context, index) {
                  final page = pages[index];
                  return Padding(
                    padding: const EdgeInsets.all(32.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 160,
                          width: 160,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            _getIconData(page['icon']!),
                            size: 80,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 40),
                        Text(
                          page['title']!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          page['desc']!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade600,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Indicators & Navigation Buttons
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      pages.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 8,
                        width: _currentPage == index ? 24 : 8,
                        decoration: BoxDecoration(
                          color: _currentPage == index ? AppColors.primary : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  _currentPage == pages.length - 1
                      ? ElevatedButton(
                          onPressed: _finishIntro,
                          child: Text(LocalizationHelper.of(context, 'get_started')),
                        )
                      : Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: _finishIntro,
                                style: OutlinedButton.styleFrom(
                                  minimumSize: const Size(0, 52),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14)),
                                ),
                                child: Text(LocalizationHelper.of(context, 'skip')),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  _pageController.nextPage(
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeIn,
                                  );
                                },
                                child: Text(LocalizationHelper.of(context, 'next')),
                              ),
                            ),
                          ],
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIconData(String name) {
    switch (name) {
      case 'analytics_rounded':
        return Icons.analytics_rounded;
      case 'campaign_rounded':
        return Icons.campaign_rounded;
      default:
        return Icons.school_rounded;
    }
  }
}
