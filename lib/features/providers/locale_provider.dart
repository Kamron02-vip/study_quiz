import 'package:flutter/material.dart';
import '../../core/services/preferences_service.dart';

class LocaleProvider extends ChangeNotifier {
  final PreferencesService _prefs;
  late String _localeCode;

  LocaleProvider(this._prefs) {
    _localeCode = _prefs.locale;
  }

  String get localeCode => _localeCode;
  Locale get locale => Locale(_localeCode);

  Future<void> setLocale(String code) async {
    _localeCode = code;
    await _prefs.setLocale(code);
    notifyListeners();
  }
}
