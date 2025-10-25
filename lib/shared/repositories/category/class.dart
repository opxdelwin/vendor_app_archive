import '../admin_data/class.dart';

class Category {
  final String id;
  final String name;
  final String imageUrl;
  final List<String> subCategoryIds;
  final String branchId;
  final AdminData? adminData;

  Category({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.subCategoryIds,
    required this.branchId,
    this.adminData,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        id: json['id'] ?? '',
        name: json['name'] ?? '',
        imageUrl: json['imageUrl'] ?? '',
        subCategoryIds: List<String>.from(json['subCategoryIds'] ?? []),
        branchId: json['branchId'] ?? '',
        adminData: json['adminData'] != null
            ? AdminData.fromJson(json['adminData'])
            : null,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'imageUrl': imageUrl,
        'subCategoryIds': subCategoryIds,
        'branchId': branchId,
        'adminData': adminData?.toJson(),
      };
}
