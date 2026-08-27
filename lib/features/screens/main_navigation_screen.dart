import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/services/connectivity_service.dart';
import '../../core/utils/localization_helper.dart';
import '../../core/widgets/no_internet_widget.dart';
import '../providers/locale_provider.dart';
import 'home/home_screen.dart';
import 'search/search_screen.dart';
import 'category/category_screen.dart';
import 'profile/profile_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    SearchScreen(),
    CategoryScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final connectivity = context.watch<ConnectivityService>();
    // Listen to locale changes for dynamic bottom bar rebuilds
    context.watch<LocaleProvider>();

    if (!connectivity.isOnline) {
      return Scaffold(
        body: NoInternetWidget(
          onRetry: () {
            setState(() {});
          },
        ),
      );
    }

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 10,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Theme.of(context).primaryColor,
          unselectedItemColor: Colors.grey,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
          items: [
            BottomNavigationBarItem(
              icon: const Icon(Icons.home_rounded),
              label: LocalizationHelper.of(context, 'nav_home'),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.search_rounded),
              label: LocalizationHelper.of(context, 'nav_search'),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.category_rounded),
              label: LocalizationHelper.of(context, 'nav_categories'),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.person_rounded),
              label: LocalizationHelper.of(context, 'nav_profile'),
            ),
          ],
        ),
      ),
    );
  }
}
