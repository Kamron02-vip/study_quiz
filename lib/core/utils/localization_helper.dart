import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../features/providers/locale_provider.dart';

class LocalizationHelper {
  static final Map<String, Map<String, String>> _localizedValues = {};
  static String currentLanguageCode = 'uz';

  static Future<void> load() async {
    for (String code in ['uz', 'ru', 'en']) {
      try {
        final jsonString = await rootBundle.loadString('assets/translations/$code.json');
        final Map<String, dynamic> jsonMap = json.decode(jsonString);
        _localizedValues[code] = jsonMap.map((key, value) => MapEntry(key, value.toString()));
      } catch (e) {
        _localizedValues[code] = {};
      }
    }
  }

  /// Reads locale directly from [LocaleProvider] via [context].
  /// This ensures the text ALWAYS reflects the current language when the widget rebuilds.
  static String of(BuildContext context, String key) {
    final code = Provider.of<LocaleProvider>(context, listen: false).localeCode;
    return _get(code, key);
  }

  /// Falls back to static [currentLanguageCode] — use only in places where
  /// context is unavailable or the widget already watches LocaleProvider.
  static String tr(String key, [String? languageCode]) {
    final code = languageCode ?? currentLanguageCode;
    return _get(code, key);
  }

  static String _get(String code, String key) {
    if (_localizedValues.containsKey(code) &&
        _localizedValues[code]!.containsKey(key)) {
      return _localizedValues[code]![key]!;
    }
    // Fallback to uz, then to key itself
    if (_localizedValues.containsKey('uz') &&
        _localizedValues['uz']!.containsKey(key)) {
      return _localizedValues['uz']![key]!;
    }
    return key;
  }
}

extension TranslateString on String {
  String tr([String? languageCode]) {
    return LocalizationHelper.tr(this, languageCode);
  }
}
