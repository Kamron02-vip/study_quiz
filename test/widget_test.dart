import 'package:flutter_test/flutter_test.dart';
import 'package:study_quiz/app/app.dart';
import 'package:study_quiz/core/services/preferences_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await PreferencesService.getInstance();
    await tester.pumpWidget(StudyQuizApp(prefs: prefs));
    expect(find.text('StudyQuiz'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
  });
}
