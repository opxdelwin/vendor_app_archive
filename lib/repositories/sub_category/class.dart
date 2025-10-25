class SubCategory {
  final String id;
  final String name;
  final String imageUrl;
  final String categoryId;

  SubCategory({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.categoryId,
  });

  factory SubCategory.fromJson(Map<String, dynamic> json) => SubCategory(
        id: json['id'] ?? '',
        name: json['name'] ?? '',
        imageUrl: json['image_url'] ?? '',
        categoryId: json['category_id'] ?? '',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'image_url': imageUrl,
        'category_id': categoryId,
      };
}
