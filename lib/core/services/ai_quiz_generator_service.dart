import '../../features/models/quiz_model.dart';
import '../../features/models/question_model.dart';

class AiQuizGeneratorService {
  static QuizModel generateQuiz({
    required String topic,
    required String categoryId,
    int timerMinutes = 15,
  }) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final List<QuestionModel> questions = [];

    final cleanTopic = topic.trim();

    if (cleanTopic.toLowerCase().contains('math') ||
        cleanTopic.toLowerCase().contains('matematik') ||
        cleanTopic.toLowerCase().contains('tenglama') ||
        cleanTopic.toLowerCase().contains('hisob')) {
      questions.addAll([
        QuestionModel(
          id: 'q_${timestamp}_1',
          questionText: '$cleanTopic: 15 * 12 amali natijasi nechaga teng?',
          options: ['180', '160', '190', '175'],
          correctOptionIndex: 0,
        ),
        QuestionModel(
          id: 'q_${timestamp}_2',
          questionText: '$cleanTopic: 3x - 9 = 0 tenglamadan x ni toping?',
          options: ['2', '3', '4', '9'],
          correctOptionIndex: 1,
        ),
        QuestionModel(
          id: 'q_${timestamp}_3',
          questionText: '$cleanTopic: 2 ning 5-darajasi (2^5) nechaga teng?',
          options: ['16', '25', '32', '64'],
          correctOptionIndex: 2,
        ),
        QuestionModel(
          id: 'q_${timestamp}_4',
          questionText: '$cleanTopic: Kvadratning tomoni 6 sm bo\'lsa, uning yuzi necha sm²?',
          options: ['24', '36', '12', '48'],
          correctOptionIndex: 1,
        ),
        QuestionModel(
          id: 'q_${timestamp}_5',
          questionText: '$cleanTopic: Doiraning yuzi formulasi qaysi?',
          options: ['S = πr²', 'S = 2πr', 'S = a * b', 'S = a²'],
          correctOptionIndex: 0,
        ),
      ]);
    } else if (cleanTopic.toLowerCase().contains('eng') ||
        cleanTopic.toLowerCase().contains('ingliz') ||
        cleanTopic.toLowerCase().contains('grammar')) {
      questions.addAll([
        QuestionModel(
          id: 'q_${timestamp}_1',
          questionText: '$cleanTopic: Choose the correct verb form: He _____ playing football yesterday.',
          options: ['was', 'is', 'were', 'has been'],
          correctOptionIndex: 0,
        ),
        QuestionModel(
          id: 'q_${timestamp}_2',
          questionText: '$cleanTopic: What is the antonym of the word "Ancient"?',
          options: ['Old', 'Modern', 'Heavy', 'Dark'],
          correctOptionIndex: 1,
        ),
        QuestionModel(
          id: 'q_${timestamp}_3',
          questionText: '$cleanTopic: Complete the sentence: I haven\'t seen him _____ 2020.',
          options: ['for', 'since', 'during', 'from'],
          correctOptionIndex: 1,
        ),
        QuestionModel(
          id: 'q_${timestamp}_4',
          questionText: '$cleanTopic: Which of the following is a noun?',
          options: ['Quickly', 'Knowledge', 'Beautiful', 'Run'],
          correctOptionIndex: 1,
        ),
      ]);
    } else {
      questions.addAll([
        QuestionModel(
          id: 'q_${timestamp}_1',
          questionText: '$cleanTopic mavzusi bo\'yicha 1-savol: Ushbu fan bo\'yicha eng asosiy tushuncha qaysi?',
          options: ['Nazariy asoslar', 'Amaliy mashqlar', 'Tarixiy manbalar', 'Mantiqiy xulosalar'],
          correctOptionIndex: 0,
        ),
        QuestionModel(
          id: 'q_${timestamp}_2',
          questionText: '$cleanTopic mavzusi bo\'yicha 2-savol: Qaysi javobda to\'g\'ri ta\'rif berilgan?',
          options: ['A va B variantlar', 'Faqat birinchi ta\'rif', 'Barcha variantlar xato', 'Mantiqiy model'],
          correctOptionIndex: 1,
        ),
        QuestionModel(
          id: 'q_${timestamp}_3',
          questionText: '$cleanTopic mavzusini o\'rganishda eng muhim bosqich qaysi?',
          options: ['Qoidalarni yodlash', 'Tahlil va amaliyot', 'Tarixini o\'rganish', 'Xulosa chiqarish'],
          correctOptionIndex: 1,
        ),
        QuestionModel(
          id: 'q_${timestamp}_4',
          questionText: '$cleanTopic bo\'yicha 4-savol: Asosiy qonuniyat nimadan iborat?',
          options: ['Izchillik va mantiq', 'Tasodifiy natija', 'Faqat formula', 'Shartli gipoteza'],
          correctOptionIndex: 0,
        ),
      ]);
    }

    return QuizModel(
      quizId: 'auto_quiz_$timestamp',
      categoryId: categoryId,
      title: '⚡ Auto-Generated: $cleanTopic',
      timerMinutes: timerMinutes,
      questions: questions,
    );
  }
}
