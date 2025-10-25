import '../../services/api_client.dart';
import 'class.dart';

class VendorRepository extends BaseRepository<Vendor> {
  // GET /v1/vendors - Get all vendors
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

    return await ApiClient.get('vendors', queryParams: params);
  }

  // POST /v1/vendors - Create a new vendor
  Future<ApiResponse> createVendor(Map<String, dynamic> vendorData) async {
    return await ApiClient.post('vendors', vendorData);
  }

  // GET /v1/vendors/{id} - Get vendor by ID
  Future<ApiResponse> getVendor(String vendorId) async {
    return await ApiClient.get('vendors/$vendorId');
  }

  // DELETE /v1/vendors/{id} - Delete vendor
  Future<ApiResponse> deleteVendor(String vendorId) async {
    return await ApiClient.delete('vendors/$vendorId');
  }

  // PATCH /v1/vendors/{id} - Update vendor
  Future<ApiResponse> updateVendor(
      String vendorId, Map<String, dynamic> updates) async {
    return await ApiClient.patch('vendors/$vendorId', updates);
  }

  // GET /v1/vendors/signIn - Get user entity for vendor sign in
  Future<ApiResponse> signInVendor() async {
    return await ApiClient.get('vendors/signIn');
  }

  // Additional helper methods for common operations

  // Get vendors by branch
  Future<ApiResponse> getVendorsByBranch(
    String branchId, {
    int page = 1,
    int limit = 20,
  }) async {
    return await getAllVendors(page: page, limit: limit, branchId: branchId);
  }

  // Search vendors by name or shop name
  Future<ApiResponse> searchVendors(
    String query, {
    int page = 1,
    int limit = 20,
  }) async {
    return await getAllVendors(page: page, limit: limit, search: query);
  }

  // Update vendor profile information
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

  // Update vendor contact information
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

  // Get vendor statistics
  Future<ApiResponse> getVendorStats(String vendorId) async {
    return await ApiClient.get('vendors/$vendorId/stats');
  }

  // Get vendor orders
  Future<ApiResponse> getVendorOrders(
    String vendorId, {
    int page = 1,
    int limit = 20,
    String? status,
  }) async {
    final params = <String, String>{
      'page': page.toString(),
      'limit': limit.toString(),
    };

    if (status != null) {
      params['status'] = status;
    }

    return await ApiClient.get('vendors/$vendorId/orders', queryParams: params);
  }

  // Get vendor products
  Future<ApiResponse> getVendorProducts(
    String vendorId, {
    int page = 1,
    int limit = 20,
    bool? isActive,
  }) async {
    final params = <String, String>{
      'page': page.toString(),
      'limit': limit.toString(),
    };

    if (isActive != null) {
      params['isActive'] = isActive.toString();
    }

    return await ApiClient.get('vendors/$vendorId/products',
        queryParams: params);
  }

  // Activate/deactivate vendor
  Future<ApiResponse> updateVendorStatus(String vendorId, bool isActive) async {
    return await updateVendor(vendorId, {'is_active': isActive});
  }

  // Helper method to parse vendor data
  Vendor parseVendor(Map<String, dynamic> json) => Vendor.fromJson(json);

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
}
