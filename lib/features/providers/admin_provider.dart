import 'package:flutter/material.dart';
import '../../core/services/firebase_service.dart';
import '../models/category_model.dart';
import '../models/quiz_model.dart';
import '../models/carousel_model.dart';

class AdminProvider extends ChangeNotifier {
  final FirebaseService _firebaseService;
  bool _isLoading = false;

  AdminProvider(this._firebaseService);

  bool get isLoading => _isLoading;

  Future<bool> addCategory(CategoryModel category) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _firebaseService.addCategory(category);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> addQuiz(QuizModel quiz) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _firebaseService.addQuiz(quiz);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> addCarousel(CarouselModel carousel) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _firebaseService.addCarousel(carousel);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
