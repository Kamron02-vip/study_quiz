import 'dart:convert';
import 'package:flutter/material.dart';
import '../../core/services/preferences_service.dart';
import '../../core/services/notification_service.dart';
import '../../core/utils/localization_helper.dart';

class CommentModel {
  final String id;
  final String userName;
  final String text;
  final int rating;
  final DateTime date;

  CommentModel({
    required this.id,
    required this.userName,
    required this.text,
    this.rating = 5,
    required this.date,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      id: json['id'] ?? '',
      userName: json['user_name'] ?? 'Foydalanuvchi',
      text: json['text'] ?? '',
      rating: json['rating'] ?? 5,
      date: json['date'] != null ? DateTime.parse(json['date']) : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_name': userName,
      'text': text,
      'rating': rating,
      'date': date.toIso8601String(),
    };
  }
}

class CommentsProvider extends ChangeNotifier {
  final PreferencesService _prefs;
  List<CommentModel> _comments = [];

  CommentsProvider(this._prefs) {
    _loadComments();
  }

  List<CommentModel> get comments => _comments;

  double get averageRating {
    if (_comments.isEmpty) return 5.0;
    final total = _comments.fold(0, (sum, c) => sum + c.rating);
    return total / _comments.length;
  }

  void _loadComments() {
    final storedComments = _prefs.comments;
    if (storedComments.isEmpty) {
      final currentUserName = _prefs.userEmail.isNotEmpty ? _prefs.userEmail.split('@').first : 'Asilbek';
      _comments = [
        CommentModel(
          id: 'c1',
          userName: currentUserName,
          text: 'Juda ajoyib va foydali ilova ekan, tavsiya qilaman!',
          rating: 5,
          date: DateTime.now().subtract(const Duration(hours: 2)),
        ),
        CommentModel(
          id: 'c2',
          userName: 'Madina',
          text: 'Matematikadan testlar juda sifatli tuzilgan.',
          rating: 5,
          date: DateTime.now().subtract(const Duration(days: 1)),
        ),
      ];
      _saveComments();
    } else {
      _comments = storedComments.map((str) => CommentModel.fromJson(jsonDecode(str))).toList();
    }
  }

  Future<void> _saveComments() async {
    final commentsData = _comments.map((c) => jsonEncode(c.toJson())).toList();
    await _prefs.saveComments(commentsData);
  }

  Future<void> addComment(BuildContext context, String userName, String text, {int rating = 5}) async {
    if (text.trim().isEmpty) return;

    final newComment = CommentModel(
      id: 'comm_${DateTime.now().millisecondsSinceEpoch}',
      userName: userName.isEmpty ? 'Foydalanuvchi' : userName,
      text: text.trim(),
      rating: rating,
      date: DateTime.now(),
    );

    _comments.insert(0, newComment);
    _saveComments();
    notifyListeners();

    NotificationService.showMessage(context, LocalizationHelper.of(context, 'comment_accepted_notification'));
  }

  void deleteComment(String commentId) {
    _comments.removeWhere((c) => c.id == commentId);
    _saveComments();
    notifyListeners();
  }

  void editComment(String commentId, String newText, int newRating) {
    final index = _comments.indexWhere((c) => c.id == commentId);
    if (index != -1) {
      final old = _comments[index];
      _comments[index] = CommentModel(
        id: old.id,
        userName: old.userName,
        text: newText,
        rating: newRating,
        date: old.date,
      );
      _saveComments();
      notifyListeners();
    }
  }
}
