import 'dart:convert';
import 'package:flutter/services.dart';

class LocalizationHelper {
  static final Map<String, Map<String, String>> _localizedValues = {};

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

  static String translate(String key, String languageCode) {
    if (_localizedValues.containsKey(languageCode) &&
        _localizedValues[languageCode]!.containsKey(key)) {
      return _localizedValues[languageCode]![key]!;
    }
    return key;
  }
}

extension TranslateString on String {
  String tr(String languageCode) {
    return LocalizationHelper.translate(this, languageCode);
  }
}
