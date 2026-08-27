import 'package:flutter/material.dart';
import '../models/video_lesson_model.dart';

class VideoProvider extends ChangeNotifier {
  final List<VideoLessonModel> _videos = [];

  List<VideoLessonModel> get videos => _videos;

  List<VideoLessonModel> getVideosByCategory(String categoryId) {
    if (categoryId.isEmpty) return _videos;
    return _videos.where((v) => v.categoryId == categoryId).toList();
  }

  Future<void> addVideoLesson(VideoLessonModel newVideo) async {
    _videos.insert(0, newVideo);
    notifyListeners();
  }
}
