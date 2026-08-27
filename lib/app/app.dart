import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'config/app_themes.dart';
import 'config/app_routes.dart';
import '../core/services/preferences_service.dart';
import '../core/services/connectivity_service.dart';
import '../core/services/firebase_service.dart';
import '../features/providers/theme_provider.dart';
import '../features/providers/locale_provider.dart';
import '../features/providers/auth_provider.dart';
import '../features/providers/quiz_provider.dart';
import '../features/providers/search_provider.dart';
import '../features/providers/admin_provider.dart';
import '../features/providers/comments_provider.dart';

import '../features/screens/intro/splash_screen.dart';
import '../features/screens/intro/intro_screen.dart';
import '../features/screens/auth/sign_in_screen.dart';
import '../features/screens/auth/sign_up_screen.dart';
import '../features/screens/main_navigation_screen.dart';
import '../features/screens/home/home_screen.dart';
import '../features/screens/category/category_screen.dart';
import '../features/screens/quiz/quiz_screen.dart';
import '../features/screens/result/result_screen.dart';
import '../features/screens/profile/profile_screen.dart';
import '../features/screens/search/search_screen.dart';
import '../features/screens/settings/settings_screen.dart';
import '../features/screens/news/news_screen.dart';
import '../features/screens/news/news_detail_screen.dart';
import '../features/screens/info/info_screen.dart';
import '../features/screens/contact/contact_screen.dart';
import '../features/screens/comments/comments_screen.dart';
import '../features/screens/admin/admin_dashboard_screen.dart';
import '../features/screens/admin/add_quiz_screen.dart';
import '../features/screens/admin/manage_carousel_screen.dart';
import '../features/screens/admin/manage_categories_screen.dart';
import '../features/screens/admin/auto_quiz_generator_screen.dart';
import '../features/models/news_model.dart';

class StudyQuizApp extends StatelessWidget {
  final PreferencesService prefs;

  const StudyQuizApp({super.key, required this.prefs});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<PreferencesService>.value(value: prefs),
        Provider<FirebaseService>(create: (_) => FirebaseService()),
        ChangeNotifierProvider<ConnectivityService>(create: (_) => ConnectivityService()),
        ChangeNotifierProvider<ThemeProvider>(create: (_) => ThemeProvider(prefs)),
        ChangeNotifierProvider<LocaleProvider>(create: (_) => LocaleProvider(prefs)),
        ChangeNotifierProvider<AuthProvider>(create: (_) => AuthProvider(prefs)),
        ChangeNotifierProvider<CommentsProvider>(create: (_) => CommentsProvider(prefs)),
        ChangeNotifierProvider<QuizProvider>(
          create: (ctx) => QuizProvider(ctx.read<FirebaseService>()),
        ),
        ChangeNotifierProvider<SearchProvider>(
          create: (ctx) => SearchProvider(prefs, ctx.read<FirebaseService>()),
        ),
        ChangeNotifierProvider<AdminProvider>(
          create: (ctx) => AdminProvider(ctx.read<FirebaseService>()),
        ),
      ],
      child: Consumer2<ThemeProvider, LocaleProvider>(
        builder: (context, themeProvider, localeProvider, child) {
          return MaterialApp(
            title: 'StudyQuiz',
            debugShowCheckedModeBanner: false,
            theme: AppThemes.lightTheme,
            darkTheme: AppThemes.darkTheme,
            themeMode: themeProvider.themeMode,
            locale: localeProvider.locale,
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('uz'),
              Locale('ru'),
              Locale('en'),
            ],
            initialRoute: AppRoutes.splash,
            routes: {
              AppRoutes.splash: (context) => const SplashScreen(),
              AppRoutes.intro: (context) => const IntroScreen(),
              AppRoutes.signIn: (context) => const SignInScreen(),
              AppRoutes.signUp: (context) => const SignUpScreen(),
              AppRoutes.mainNav: (context) => const MainNavigationScreen(),
              AppRoutes.home: (context) => const HomeScreen(),
              AppRoutes.category: (context) => const CategoryScreen(),
              AppRoutes.quiz: (context) => const QuizScreen(),
              AppRoutes.result: (context) => const ResultScreen(),
              AppRoutes.profile: (context) => const ProfileScreen(),
              AppRoutes.search: (context) => const SearchScreen(),
              AppRoutes.settings: (context) => const SettingsScreen(),
              AppRoutes.news: (context) => const NewsScreen(),
              AppRoutes.info: (context) => const InfoScreen(),
              AppRoutes.contact: (context) => const ContactScreen(),
              AppRoutes.comments: (context) => const CommentsScreen(),
              AppRoutes.adminDashboard: (context) => const AdminDashboardScreen(),
              AppRoutes.addQuiz: (context) => const AddQuizScreen(),
              AppRoutes.manageCarousel: (context) => const ManageCarouselScreen(),
              AppRoutes.manageCategories: (context) => const ManageCategoriesScreen(),
              AppRoutes.autoQuizGenerator: (context) => const AutoQuizGeneratorScreen(),
            },
            onGenerateRoute: (settings) {
              if (settings.name == AppRoutes.newsDetail) {
                final news = settings.arguments as NewsModel;
                return MaterialPageRoute(
                  builder: (context) => NewsDetailScreen(news: news),
                );
              }
              return null;
            },
          );
        },
      ),
    );
  }
}
