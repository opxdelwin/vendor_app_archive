import 'package:mysanji_vendor_app/shared/repositories/sub_category/class.dart';
import 'package:mysanji_vendor_app/shared/services/api_client.dart';

class SubCategoryRepository extends BaseRepository<SubCategory> {
  @override
  String get endpoint => 'subCategories';

  @override
  SubCategory fromJson(Map<String, dynamic> json) => SubCategory.fromJson(json);

  @override
  Map<String, dynamic> toJson(SubCategory item) => item.toJson();

  Future<SubCategory> create(SubCategory item) async {
    final response = await ApiClient.post(endpoint, toJson(item));
    if (response.success && response.data != null) {
      return fromJson(response.data!);
    }
    throw Exception(response.error ?? 'Failed to create category');
  }
}
