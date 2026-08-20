class CategoryModel {
  final String id;
  final String title;
  final String iconName;
  final String imageUrl;

  CategoryModel({
    required this.id,
    required this.title,
    required this.iconName,
    required this.imageUrl,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      iconName: json['icon_name'] ?? 'book',
      imageUrl: json['image_url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'icon_name': iconName,
      'image_url': imageUrl,
    };
  }
}
