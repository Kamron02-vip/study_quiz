import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'app/app.dart';
import 'core/services/preferences_service.dart';
import 'core/utils/localization_helper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint("Firebase initialization info: $e");
  }

  // Load localization resources
  await LocalizationHelper.load();

  // Initialize SharedPreferences service
  final prefs = await PreferencesService.getInstance();

  runApp(StudyQuizApp(prefs: prefs));
}

