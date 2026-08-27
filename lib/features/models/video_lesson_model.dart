class VideoLessonModel {
  final String id;
  final String title;
  final String categoryId;
  final String categoryTitle;
  final String videoUrl;
  final String thumbnailUrl;
  final String duration;
  final String description;
  final DateTime createdAt;

  VideoLessonModel({
    required this.id,
    required this.title,
    required this.categoryId,
    required this.categoryTitle,
    required this.videoUrl,
    required this.thumbnailUrl,
    required this.duration,
    required this.description,
    required this.createdAt,
  });

  factory VideoLessonModel.fromJson(Map<String, dynamic> json) {
    return VideoLessonModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      categoryId: json['category_id'] ?? 'math',
      categoryTitle: json['category_title'] ?? 'Matematika',
      videoUrl: json['video_url'] ?? '',
      thumbnailUrl: json['thumbnail_url'] ?? '',
      duration: json['duration'] ?? '10:00',
      description: json['description'] ?? '',
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category_id': categoryId,
      'category_title': categoryTitle,
      'video_url': videoUrl,
      'thumbnail_url': thumbnailUrl,
      'duration': duration,
      'description': description,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
