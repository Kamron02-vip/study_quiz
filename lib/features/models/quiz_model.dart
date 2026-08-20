import 'question_model.dart';

class QuizModel {
  final String quizId;
  final String categoryId;
  final String title;
  final int timerMinutes;
  final List<QuestionModel> questions;

  QuizModel({
    required this.quizId,
    required this.categoryId,
    required this.title,
    required this.timerMinutes,
    required this.questions,
  });

  factory QuizModel.fromJson(Map<String, dynamic> json) {
    return QuizModel(
      quizId: json['quiz_id'] ?? '',
      categoryId: json['category_id'] ?? '',
      title: json['title'] ?? '',
      timerMinutes: json['timer_minutes'] ?? 15,
      questions: (json['questions'] as List<dynamic>?)
              ?.map((q) => QuestionModel.fromJson(q))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'quiz_id': quizId,
      'category_id': categoryId,
      'title': title,
      'timer_minutes': timerMinutes,
      'questions': questions.map((q) => q.toJson()).toList(),
    };
  }
}
