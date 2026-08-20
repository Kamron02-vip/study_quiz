import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/services/firebase_service.dart';
import '../models/quiz_model.dart';
import '../models/question_model.dart';
import '../models/result_model.dart';

class QuizProvider extends ChangeNotifier {
  final FirebaseService _firebaseService;

  QuizModel? _currentQuiz;
  int _currentQuestionIndex = 0;
  final Map<int, int> _selectedAnswers = {}; // QuestionIndex -> SelectedOptionIndex
  Timer? _timer;
  int _secondsRemaining = 0;
  bool _isQuizCompleted = false;
  ResultModel? _lastResult;

  QuizProvider(this._firebaseService);

  QuizModel? get currentQuiz => _currentQuiz;
  int get currentQuestionIndex => _currentQuestionIndex;
  Map<int, int> get selectedAnswers => _selectedAnswers;
  int get secondsRemaining => _secondsRemaining;
  bool get isQuizCompleted => _isQuizCompleted;
  ResultModel? get lastResult => _lastResult;

  QuestionModel? get currentQuestion {
    if (_currentQuiz != null && _currentQuestionIndex < _currentQuiz!.questions.length) {
      return _currentQuiz!.questions[_currentQuestionIndex];
    }
    return null;
  }

  void startQuiz(QuizModel quiz) {
    _currentQuiz = quiz;
    _currentQuestionIndex = 0;
    _selectedAnswers.clear();
    _isQuizCompleted = false;
    _lastResult = null;
    _secondsRemaining = quiz.timerMinutes * 60;

    _startTimer();
    notifyListeners();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        _secondsRemaining--;
        notifyListeners();
      } else {
        _timer?.cancel();
        completeQuiz();
      }
    });
  }

  void selectAnswer(int questionIndex, int optionIndex) {
    _selectedAnswers[questionIndex] = optionIndex;
    notifyListeners();
  }

  void nextQuestion() {
    if (_currentQuiz != null && _currentQuestionIndex < _currentQuiz!.questions.length - 1) {
      _currentQuestionIndex++;
      notifyListeners();
    }
  }

  void previousQuestion() {
    if (_currentQuestionIndex > 0) {
      _currentQuestionIndex--;
      notifyListeners();
    }
  }

  Future<ResultModel> completeQuiz({String userId = 'user_id'}) async {
    _timer?.cancel();
    _isQuizCompleted = true;

    int correct = 0;
    if (_currentQuiz != null) {
      for (int i = 0; i < _currentQuiz!.questions.length; i++) {
        if (_selectedAnswers[i] == _currentQuiz!.questions[i].correctOptionIndex) {
          correct++;
        }
      }
    }

    int total = _currentQuiz?.questions.length ?? 0;
    double percentage = total > 0 ? (correct / total) * 100 : 0.0;
    int score = correct * 10;

    _lastResult = ResultModel(
      id: 'res_${DateTime.now().millisecondsSinceEpoch}',
      userId: userId,
      quizTitle: _currentQuiz?.title ?? 'Quiz',
      score: score,
      totalQuestions: total,
      correctAnswers: correct,
      percentage: percentage,
      timestamp: DateTime.now(),
    );

    if (_lastResult != null) {
      await _firebaseService.saveResult(_lastResult!);
    }

    notifyListeners();
    return _lastResult!;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
