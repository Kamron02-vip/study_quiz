class ResultModel {
  final String id;
  final String userId;
  final String quizTitle;
  final int score;
  final int totalQuestions;
  final int correctAnswers;
  final double percentage;
  final DateTime timestamp;

  ResultModel({
    required this.id,
    required this.userId,
    required this.quizTitle,
    required this.score,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.percentage,
    required this.timestamp,
  });

  factory ResultModel.fromJson(Map<String, dynamic> json) {
    return ResultModel(
      id: json['id'] ?? '',
      userId: json['user_id'] ?? '',
      quizTitle: json['quiz_title'] ?? '',
      score: json['score'] ?? 0,
      totalQuestions: json['total_questions'] ?? 0,
      correctAnswers: json['correct_answers'] ?? 0,
      percentage: (json['percentage'] ?? 0.0).toDouble(),
      timestamp: json['timestamp'] != null
          ? DateTime.parse(json['timestamp'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'quiz_title': quizTitle,
      'score': score,
      'total_questions': totalQuestions,
      'correct_answers': correctAnswers,
      'percentage': percentage,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}
