import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  static const String _keyIsFirstTime = 'is_first_time';
  static const String _keyLocale = 'app_locale';
  static const String _keyIsDark = 'is_dark_mode';
  static const String _keySearchHistory = 'search_history';
  static const String _keyIsLoggedIn = 'is_logged_in';
  static const String _keyUserEmail = 'user_email';
  static const String _keyUserName = 'user_name';
  static const String _keyUserRole = 'user_role';
  static const String _keyComments = 'comments_data';

  final SharedPreferences _prefs;

  PreferencesService(this._prefs);

  static Future<PreferencesService> getInstance() async {
    final prefs = await SharedPreferences.getInstance();
    return PreferencesService(prefs);
  }

  // Intro
  bool get isFirstTime => _prefs.getBool(_keyIsFirstTime) ?? true;
  Future<void> setFirstTimeCompleted() async {
    await _prefs.setBool(_keyIsFirstTime, false);
  }

  // Theme Mode
  bool get isDark => _prefs.getBool(_keyIsDark) ?? false;
  Future<void> setDarkMode(bool isDark) async {
    await _prefs.setBool(_keyIsDark, isDark);
  }

  // Locale
  String get locale => _prefs.getString(_keyLocale) ?? 'uz';
  Future<void> setLocale(String locale) async {
    await _prefs.setString(_keyLocale, locale);
  }

  // Search History
  List<String> get searchHistory => _prefs.getStringList(_keySearchHistory) ?? [];
  Future<void> addSearchQuery(String query) async {
    final history = searchHistory;
    if (query.trim().isEmpty) return;
    history.remove(query.trim());
    history.insert(0, query.trim());
    if (history.length > 10) history.removeLast();
    await _prefs.setStringList(_keySearchHistory, history);
  }

  Future<void> clearSearchHistory() async {
    await _prefs.setStringList(_keySearchHistory, []);
  }

  // Session
  bool get isLoggedIn => _prefs.getBool(_keyIsLoggedIn) ?? false;
  String get userEmail => _prefs.getString(_keyUserEmail) ?? '';
  String get userName => _prefs.getString(_keyUserName) ?? 'User';
  String get userRole => _prefs.getString(_keyUserRole) ?? 'user';

  Future<void> saveUserSession({
    required String email,
    required String name,
    required String role,
  }) async {
    await _prefs.setBool(_keyIsLoggedIn, true);
    await _prefs.setString(_keyUserEmail, email);
    await _prefs.setString(_keyUserName, name);
    await _prefs.setString(_keyUserRole, role);
  }

  Future<void> clearUserSession() async {
    await _prefs.setBool(_keyIsLoggedIn, false);
    await _prefs.setString(_keyUserEmail, '');
    await _prefs.setString(_keyUserName, '');
    await _prefs.setString(_keyUserRole, 'user');
  }

  // Comments
  List<String> get comments => _prefs.getStringList(_keyComments) ?? [];
  Future<void> saveComments(List<String> commentsData) async {
    await _prefs.setStringList(_keyComments, commentsData);
  }
}
