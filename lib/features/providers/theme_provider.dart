import 'package:flutter/material.dart';
import '../../core/services/preferences_service.dart';

class ThemeProvider extends ChangeNotifier {
  final PreferencesService _prefs;
  late bool _isDark;

  ThemeProvider(this._prefs) {
    _isDark = _prefs.isDark;
  }

  bool get isDark => _isDark;
  ThemeMode get themeMode => _isDark ? ThemeMode.dark : ThemeMode.light;

  Future<void> toggleTheme(bool value) async {
    _isDark = value;
    await _prefs.setDarkMode(value);
    notifyListeners();
  }
}
