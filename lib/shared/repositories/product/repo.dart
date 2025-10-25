import 'package:mysanji_vendor_app/shared/repositories/product/class.dart';
import 'package:mysanji_vendor_app/shared/services/api_client.dart';

class ProductRepository extends BaseRepository<Product> {
  @override
  String get endpoint => 'products';

  @override
  Product fromJson(Map<String, dynamic> json) => Product.fromJson(json);

  @override
  Map<String, dynamic> toJson(Product item) => item.toJson();

  @override
  Future<PaginatedResponse<Product>> getPaginated({
    int page = 1,
    int limit = 20,
    Map<String, String>? filters,
  }) async {
    // Extract individual filters from the filters map
    final search = filters?['search'];
    final filter = filters?['filter'];
    final sort = filters?['sort'];
    final branchId = filters?['branchId'];
    final categoryId = filters?['categoryId'];
    final vendorId = filters?['vendorId'];
    final subcategoryId = filters?['subcategoryId'];

    final response = await getAllProducts(
      page: page,
      limit: limit,
      search: search,
      filter: filter,
      sort: sort,
      branchId: branchId,
      categoryId: categoryId,
      vendorId: vendorId,
      subcategoryId: subcategoryId,
    );

    if (response.success && response.data != null) {
      final data = response.data!;
      final items = (data['value'] as List<dynamic>? ?? [])
          .map((item) => fromJson(item as Map<String, dynamic>))
          .toList();

      final pagination = data['pagination'] as Map<String, dynamic>? ?? {};

      return PaginatedResponse(
        items: items,
        currentPage: pagination['currentPage'] ?? page,
        totalPages: pagination['totalPages'] ?? 1,
        totalItems: pagination['totalItems'] ?? items.length,
        hasNext: pagination['hasNext'] ?? false,
      );
    }

    throw Exception(response.error ?? 'Failed to fetch paginated products');
  }

  /// GET /v1/products - Get all products with pagination
  Future<ApiResponse> getAllProducts({
    int page = 1,
    int limit = 20,
    String? search,
    String? filter,
    String? sort,
    String? branchId,
    String? categoryId,
    String? vendorId,
    String? subcategoryId,
  }) async {
    final params = <String, String>{
      'page': page.toString(),
      'size': limit.toString(),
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
    if (branchId != null && branchId.isNotEmpty) {
      params['branchId'] = branchId;
    }
    if (categoryId != null && categoryId.isNotEmpty) {
      params['categoryId'] = categoryId;
    }
    if (vendorId != null && vendorId.isNotEmpty) {
      params['vendorId'] = vendorId;
    }
    if (subcategoryId != null && subcategoryId.isNotEmpty) {
      params['subcategoryId'] = subcategoryId;
    }

    return await ApiClient.get(endpoint, queryParams: params);
  }

  /// Search products with pagination
  Future<ApiResponse> searchProductsPaginated(
    String searchQuery, {
    int page = 1,
    int limit = 20,
  }) async {
    return await getAllProducts(page: page, limit: limit, search: searchQuery);
  }

  /// Get products by category with pagination
  Future<ApiResponse> getProductsByCategoryPaginated(
    String categoryId, {
    int page = 1,
    int limit = 20,
  }) async {
    return await getAllProducts(
      page: page,
      limit: limit,
      categoryId: categoryId,
    );
  }

  /// Get products by vendor with pagination
  Future<ApiResponse> getProductsByVendorPaginated(
    String vendorId, {
    int page = 1,
    int limit = 20,
  }) async {
    return await getAllProducts(page: page, limit: limit, vendorId: vendorId);
  }

  /// Get products by subcategory with pagination
  Future<ApiResponse> getProductsBySubCategoryPaginated(
    String subCategoryId, {
    int page = 1,
    int limit = 20,
  }) async {
    return await getAllProducts(
        page: page, limit: limit, subcategoryId: subCategoryId);
  }

  /// Get products by branch with pagination
  Future<ApiResponse> getProductsByBranchPaginated(
    String branchId, {
    int page = 1,
    int limit = 20,
  }) async {
    return await getAllProducts(page: page, limit: limit, branchId: branchId);
  }

  /// Get products with filters and pagination
  Future<ApiResponse> getProductsWithFiltersPaginated({
    String? filter,
    String? search,
    String? sort,
    int page = 1,
    int limit = 20,
  }) async {
    return await getAllProducts(
      page: page,
      limit: limit,
      filter: filter,
      search: search,
      sort: sort,
    );
  }

  /// Search products based on API: GET /v1/products?search=string
  Future<List<Product>> searchProducts(String searchQuery) async {
    return getAll(filters: {'search': searchQuery});
  }

  /// Get products with filters: GET /v1/products?filter=string&search=string&sort=string
  Future<List<Product>> getProductsWithFilters({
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

  /// Get products by category
  Future<List<Product>> getByCategory(String categoryId) async {
    return getAll(filters: {'filter': 'category:$categoryId'});
  }

  /// Get products by vendor
  Future<List<Product>> getByVendor(String vendorId) async {
    return getAll(filters: {'filter': 'vendor:$vendorId'});
  }

  /// Get products by subcategory
  Future<List<Product>> getBySubCategory(String subCategoryId) async {
    return getAll(filters: {'filter': 'subcategory:$subCategoryId'});
  }

  /// Create a new product: POST /v1/products
  Future<Product> create(Product item) async {
    final response = await ApiClient.post(endpoint, toJson(item));
    if (response.success && response.data != null) {
      return fromJson(response.data!['data'] ?? response.data!);
    }
    throw Exception(response.error ?? 'Failed to create product');
  }

  /// Update product: PATCH /v1/products/{id}
  Future<Product> updateProduct({
    required String productId,
    required Map<String, dynamic> updates,
  }) async {
    final response = await ApiClient.patch('$endpoint/$productId', updates);
    if (response.success && response.data != null) {
      return fromJson(response.data!['data'] ?? response.data!);
    }
    throw Exception(response.error ?? 'Failed to update product');
  }

  /// Get product by ID: GET /v1/products/{id}
  @override
  Future<Product?> getById(String id) async {
    final response = await ApiClient.get('$endpoint/$id');
    if (response.success && response.data != null) {
      return fromJson(response.data!);
    }
    return null;
  }

  /// Delete product: DELETE /v1/products/{id}
  @override
  Future<void> delete(String id) async {
    final response = await ApiClient.delete('$endpoint/$id');
    if (!response.success) {
      throw Exception(response.error ?? 'Failed to delete product');
    }
  }

  /// Create product from template: POST /v1/products/productTemplates/{productTemplateId}
  Future<Product> createFromTemplate(String productTemplateId) async {
    final response = await ApiClient.post(
        '$endpoint/productTemplates/$productTemplateId', {});
    if (response.success && response.data != null) {
      return fromJson(response.data!['data'] ?? response.data!);
    }
    throw Exception(response.error ?? 'Failed to create product from template');
  }

  /// Export all products: GET /v1/products/export
  Future<ApiResponse> exportProducts() async {
    return await ApiClient.get('$endpoint/export');
  }

  /// Get products by branch (legacy method - use getProductsByBranchPaginated for pagination)
  Future<List<Product>> getByBranch(String branchId) async {
    return getAll(filters: {'branchId': branchId});
  }

  // TODO: Add keyword-based search similar to Firebase 'arrayContains' for backward compatibility
  Future<List<Product>> searchByKeywords(String keyword) async {
    // The API search should handle this, but may need specific keyword matching
    return searchProducts(keyword);
  }
}
