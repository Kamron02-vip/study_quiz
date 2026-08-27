import 'package:flutter/material.dart';
import '../../core/services/preferences_service.dart';
import '../../core/services/notification_service.dart';
import '../../core/services/firebase_service.dart';
import '../models/quiz_model.dart';
import '../models/category_model.dart';

class SearchProvider extends ChangeNotifier {
  final PreferencesService _prefs;
  final FirebaseService _firebaseService;

  String _query = '';
  List<QuizModel> _quizResults = [];
  List<CategoryModel> _categoryResults = [];
  List<String> _searchHistory = [];

  SearchProvider(this._prefs, this._firebaseService) {
    _searchHistory = _prefs.searchHistory;
  }

  String get query => _query;
  List<QuizModel> get quizResults => _quizResults;
  List<CategoryModel> get categoryResults => _categoryResults;
  List<String> get searchHistory => _searchHistory;

  Future<void> search(BuildContext context, String searchQuery) async {
    _query = searchQuery.trim();
    if (_query.isEmpty) {
      _quizResults = [];
      _categoryResults = [];
      notifyListeners();
      return;
    }

    // Save history
    await _prefs.addSearchQuery(_query);
    _searchHistory = _prefs.searchHistory;

    // Show Local Notification safely
    if (context.mounted) {
      NotificationService.showSearchNotification(context, _query);
    }

    // Perform Search
    final allQuizzes = await _firebaseService.getQuizzes();
    final allCategories = await _firebaseService.getCategories();

    _quizResults = allQuizzes
        .where((q) => q.title.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    _categoryResults = allCategories
        .where((c) => c.title.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    notifyListeners();
  }

  Future<void> clearHistory() async {
    await _prefs.clearSearchHistory();
    _searchHistory = [];
    notifyListeners();
  }
}
