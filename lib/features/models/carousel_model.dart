class CarouselModel {
  final String id;
  final String title;
  final String imageUrl;
  final String subtitle;

  CarouselModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.subtitle,
  });

  factory CarouselModel.fromJson(Map<String, dynamic> json) {
    return CarouselModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      imageUrl: json['image_url'] ?? '',
      subtitle: json['subtitle'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'image_url': imageUrl,
      'subtitle': subtitle,
    };
  }
}
