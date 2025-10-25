import '../../services/api_client.dart';
import 'class.dart';

class VendorRepository extends BaseRepository<Vendor> {
  @override
  String get endpoint => 'vendors';

  @override
  Vendor fromJson(Map<String, dynamic> json) {
    return Vendor.fromJson(json);
  }

  @override
  Map<String, dynamic> toJson(Vendor item) {
    return item.toJson();
  }

  // ============================================================================
  // SWAGGER API ENDPOINTS (matching vendor-controller)
  // ============================================================================

  /// GET /v1/vendors - Get all vendors with pagination and filters
  Future<ApiResponse> getAllVendors({
    int page = 1,
    int limit = 20,
    String? search,
    String? branchId,
  }) async {
    final params = <String, String>{
      'page': page.toString(),
      'limit': limit.toString(),
    };

    if (search != null && search.isNotEmpty) {
      params['search'] = search;
    }
    if (branchId != null) {
      params['branchId'] = branchId;
    }

    return await ApiClient.get(endpoint, queryParams: params);
  }

  /// POST /v1/vendors - Create a new vendor
  Future<ApiResponse> createVendor(Map<String, dynamic> vendorData) async {
    return await ApiClient.post(endpoint, vendorData);
  }

  /// GET /v1/vendors/{id} - Get vendor by ID
  Future<ApiResponse> getVendorById(String vendorId) async {
    return await ApiClient.get('$endpoint/$vendorId');
  }

  /// DELETE /v1/vendors/{id} - Delete vendor by ID
  Future<ApiResponse> deleteVendor(String vendorId) async {
    return await ApiClient.delete('$endpoint/$vendorId');
  }

  /// PATCH /v1/vendors/{id} - Update vendor by ID
  Future<ApiResponse> updateVendor(
      String vendorId, Map<String, dynamic> updates) async {
    return await ApiClient.patch('$endpoint/$vendorId', updates);
  }

  /// GET /v1/vendors/signIn - Get user entity for vendor sign in
  Future<ApiResponse> signInVendor() async {
    return await ApiClient.get('$endpoint/signIn');
  }

  /// GET /v1/vendors/export - Export all vendors data
  Future<ApiResponse> exportVendors() async {
    return await ApiClient.get('$endpoint/export');
  }

  // ============================================================================
  // ADDITIONAL HELPER METHODS
  // ============================================================================

  /// Get vendors by branch
  Future<ApiResponse> getVendorsByBranch(
    String branchId, {
    int page = 1,
    int limit = 20,
  }) async {
    return await getAllVendors(page: page, limit: limit, branchId: branchId);
  }

  /// Search vendors by name or shop name
  Future<ApiResponse> searchVendors(
    String query, {
    int page = 1,
    int limit = 20,
  }) async {
    return await getAllVendors(page: page, limit: limit, search: query);
  }

  /// Update vendor profile information
  Future<ApiResponse> updateVendorProfile(
    String vendorId, {
    String? vendorName,
    String? shopName,
    String? email,
    String? address,
    String? phoneNumber,
  }) async {
    final updates = <String, dynamic>{};

    if (vendorName != null) updates['vendor_name'] = vendorName;
    if (shopName != null) updates['shop_name'] = shopName;
    if (email != null) updates['email'] = email;
    if (address != null) updates['address'] = address;
    if (phoneNumber != null) updates['phone_number'] = phoneNumber;

    return await updateVendor(vendorId, updates);
  }

  /// Update vendor contact information
  Future<ApiResponse> updateVendorContact(
    String vendorId, {
    String? email,
    String? phoneNumber,
  }) async {
    final updates = <String, dynamic>{};

    if (email != null) updates['email'] = email;
    if (phoneNumber != null) updates['phone_number'] = phoneNumber;

    return await updateVendor(vendorId, updates);
  }

  /// Activate/deactivate vendor
  Future<ApiResponse> updateVendorStatus(String vendorId, bool isActive) async {
    return await updateVendor(vendorId, {'is_active': isActive});
  }

  /// Helper method to parse vendor data
  Vendor parseVendor(Map<String, dynamic> json) => Vendor.fromJson(json);

  /// Get vendor by ID (convenience method that returns Vendor object)
  @override
  Future<Vendor?> getById(String id) async {
    final response = await getVendorById(id);
    if (response.success && response.data != null) {
      return fromJson(response.data!);
    }
    return null;
  }

  /// Delete vendor (overridden to use deleteVendor method)
  @override
  Future<void> delete(String id) async {
    final response = await deleteVendor(id);
    if (!response.success) {
      throw Exception(response.error ?? 'Failed to delete vendor');
    }
  }
}
