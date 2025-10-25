import 'package:mysanji_vendor_app/shared/repositories/product_template/class.dart';
import 'package:mysanji_vendor_app/shared/services/api_client.dart';

class ProductTemplateRepository extends BaseRepository<ProductTemplate> {
  @override
  String get endpoint => 'product-templates';

  @override
  ProductTemplate fromJson(Map<String, dynamic> json) =>
      ProductTemplate.fromJson(json);

  @override
  Map<String, dynamic> toJson(ProductTemplate item) => item.toJson();

  /// GET /v1/product-templates - Get all product templates with pagination
  Future<ApiResponse> getAllProductTemplates({
    int page = 1,
    int limit = 20,
    String? search,
    String? filter,
    String? sort,
  }) async {
    final params = <String, String>{
      'page': page.toString(),
      'limit': limit.toString(),
    };

    if (search != null && search.isNotEmpty) {
      params['search'] = search;
    }
    if (filter != null && filter.isNotEmpty) {
      params['filter'] = filter;
    }
    if (sort != null && sort.isNotEmpty) {
      params['sort'] = sort;
    }

    return await ApiClient.get(endpoint, queryParams: params);
  }

  /// Search product templates with pagination
  Future<ApiResponse> searchProductTemplatesPaginated(
    String searchQuery, {
    int page = 1,
    int limit = 20,
  }) async {
    return await getAllProductTemplates(
        page: page, limit: limit, search: searchQuery);
  }

  /// Get product templates with filters and pagination
  Future<ApiResponse> getProductTemplatesWithFiltersPaginated({
    String? filter,
    String? search,
    String? sort,
    int page = 1,
    int limit = 20,
  }) async {
    return await getAllProductTemplates(
      page: page,
      limit: limit,
      filter: filter,
      search: search,
      sort: sort,
    );
  }

  /// Search product templates based on API: GET /v1/product-templates?search=string
  Future<List<ProductTemplate>> searchProductTemplates(
      String searchQuery) async {
    return getAll(filters: {'search': searchQuery});
  }

  /// Get product templates with filters: GET /v1/product-templates?filter=string&search=string&sort=string
  Future<List<ProductTemplate>> getProductTemplatesWithFilters({
    String? filter,
    String? search,
    String? sort,
  }) async {
    final Map<String, String> queryParams = {};
    if (filter != null) queryParams['filter'] = filter;
    if (search != null) queryParams['search'] = search;
    if (sort != null) queryParams['sort'] = sort;

    return getAll(filters: queryParams);
  }

  /// Create a new product template: POST /v1/product-templates
  Future<ProductTemplate> create(ProductTemplate item) async {
    final response = await ApiClient.post(endpoint, toJson(item));
    if (response.success && response.data != null) {
      return fromJson(response.data!['data'] ?? response.data!);
    }
    throw Exception(response.error ?? 'Failed to create product template');
  }

  /// Update product template: PATCH /v1/product-templates/{id}
  Future<ProductTemplate> updateProductTemplate({
    required String productTemplateId,
    required Map<String, dynamic> updates,
  }) async {
    final response =
        await ApiClient.patch('$endpoint/$productTemplateId', updates);
    if (response.success && response.data != null) {
      return fromJson(response.data!['data'] ?? response.data!);
    }
    throw Exception(response.error ?? 'Failed to update product template');
  }

  /// Get product template by ID: GET /v1/product-templates/{id}
  @override
  Future<ProductTemplate?> getById(String id) async {
    final response = await ApiClient.get('$endpoint/$id');
    if (response.success && response.data != null) {
      return fromJson(response.data!);
    }
    return null;
  }

  /// Delete product template: DELETE /v1/product-templates/{id}
  @override
  Future<void> delete(String id) async {
    final response = await ApiClient.delete('$endpoint/$id');
    if (!response.success) {
      throw Exception(response.error ?? 'Failed to delete product template');
    }
  }

  /// Get paginated product templates using the base repository method
  Future<PaginatedResponse<ProductTemplate>> getProductTemplatesPaginated({
    int page = 1,
    int limit = 20,
    Map<String, String>? filters,
  }) async {
    return await getPaginated(page: page, limit: limit, filters: filters);
  }

  /// Search product templates by keywords
  Future<List<ProductTemplate>> searchByKeywords(String keyword) async {
    return searchProductTemplates(keyword);
  }

  /// Get product templates by name (partial match)
  Future<List<ProductTemplate>> getByNameContains(String nameQuery) async {
    return getAll(filters: {'search': nameQuery});
  }

  /// Get product templates with specific unit of measure
  Future<List<ProductTemplate>> getByUnitOfMeasure(String unitOfMeasure) async {
    return getAll(filters: {'filter': 'unitOfMeasure:$unitOfMeasure'});
  }

  /// Get product templates with minimum order quantity within range
  Future<List<ProductTemplate>> getByMinOrderQuantityRange({
    double? minQuantity,
    double? maxQuantity,
  }) async {
    final Map<String, String> filters = {};
    if (minQuantity != null) {
      filters['minQuantity'] = minQuantity.toString();
    }
    if (maxQuantity != null) {
      filters['maxQuantity'] = maxQuantity.toString();
    }
    return getAll(filters: filters);
  }

  /// Get product templates that have cut options
  Future<List<ProductTemplate>> getWithCutOptions() async {
    return getAll(filters: {'filter': 'hasCutOptions:true'});
  }

  /// Get product templates that have pricing information
  Future<List<ProductTemplate>> getWithPricing() async {
    return getAll(filters: {'filter': 'hasPricing:true'});
  }
}
