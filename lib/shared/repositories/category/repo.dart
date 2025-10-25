import 'package:mysanji_vendor_app/shared/repositories/category/class.dart';
import 'package:mysanji_vendor_app/shared/services/api_client.dart';

class CategoryRepository extends BaseRepository<Category> {
  @override
  String get endpoint => 'categories';

  @override
  Category fromJson(Map<String, dynamic> json) => Category.fromJson(json);

  @override
  Map<String, dynamic> toJson(Category item) => item.toJson();

  Future<Category> create(Category item) async {
    final response = await ApiClient.post(endpoint, toJson(item));
    if (response.success && response.data != null) {
      return fromJson(response.data!);
    }
    throw Exception(response.error ?? 'Failed to create category');
  }
}
