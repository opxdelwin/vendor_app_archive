import '../../services/api_client.dart';
import 'class.dart';

class BranchRepository extends BaseRepository<Branch> {
  // Get branch by ID
  Future<ApiResponse> getBranch(String branchId) async {
    return await ApiClient.get('branches/$branchId');
  }

  // Get all branches
  Future<ApiResponse> getAllBranches({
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

    return await ApiClient.get('branches', queryParams: params);
  }

  // Create a new branch
  Future<ApiResponse> createBranch(Map<String, dynamic> branchData) async {
    return await ApiClient.post('branches', branchData);
  }

  // Update branch
  Future<ApiResponse> updateBranch(
      String branchId, Map<String, dynamic> updates) async {
    return await ApiClient.patch('branches/$branchId', updates);
  }

  // Delete branch
  Future<ApiResponse> deleteBranch(String branchId) async {
    return await ApiClient.delete('branches/$branchId');
  }

  // Find branches near location
  Future<ApiResponse> findNearbyBranches({
    required double latitude,
    required double longitude,
    double radiusKm = 10.0,
  }) async {
    return await ApiClient.get(
        'branches/nearby?lat=$latitude&lng=$longitude&radius=$radiusKm');
  }

  // Get branches by manager
  Future<ApiResponse> getBranchesByManager(String managerId) async {
    return await ApiClient.get('branches/manager/$managerId');
  }

  // Update branch manager
  Future<ApiResponse> updateBranchManager(
      String branchId, String managerId, String managerName) async {
    return await ApiClient.put('branches/$branchId/manager', {
      'managerId': managerId,
      'managerName': managerName,
    });
  }

  // Update operating hours
  Future<ApiResponse> updateOperatingHours(
      String branchId, Map<String, String> operatingHours) async {
    return await ApiClient.put('branches/$branchId/hours', {
      'operatingHours': operatingHours,
    });
  }

  // Update branch status
  Future<ApiResponse> updateBranchStatus(String branchId, bool isActive) async {
    return await ApiClient.put(
        'branches/$branchId/status', {'isActive': isActive});
  }

  // Get branch orders
  Future<ApiResponse> getBranchOrders(
    String branchId, {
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

    return await ApiClient.get('branches/$branchId/orders',
        queryParams: params);
  }

  // ====== DELIVERY CYCLE METHODS ======

  // Trigger delivery cycle
  Future<ApiResponse> triggerDeliveryCycle(String branchId) async {
    return await ApiClient.post('branches/$branchId/deliveryCycle/trigger', {});
  }

  // Resume delivery cycle
  Future<ApiResponse> resumeDeliveryCycle(String branchId) async {
    return await ApiClient.post('branches/$branchId/deliveryCycle/resume', {});
  }

  // Refresh delivery cycle
  Future<ApiResponse> refreshDeliveryCycle(String branchId) async {
    return await ApiClient.post('branches/$branchId/deliveryCycle/refresh', {});
  }

  // Pause delivery cycle
  Future<ApiResponse> pauseDeliveryCycle(String branchId) async {
    return await ApiClient.post('branches/$branchId/deliveryCycle/pause', {});
  }

  // ====== BRANCH CATEGORIES ======

  // Get categories of a branch
  Future<ApiResponse> getBranchCategories(String branchId) async {
    return await ApiClient.get('branches/$branchId/categories');
  }

  // ====== AUTHENTICATION ======

  // Branch sign-in
  Future<ApiResponse> branchSignIn() async {
    return await ApiClient.get('branches/signIn');
  }

  // ====== EXPORT ======

  // Export branches
  Future<ApiResponse> exportBranches({
    String? format,
    Map<String, String>? filters,
  }) async {
    final params = <String, String>{};

    if (format != null) {
      params['format'] = format;
    }

    if (filters != null) {
      params.addAll(filters);
    }

    return await ApiClient.get('branches/export',
        queryParams: params.isNotEmpty ? params : null);
  }

  // Helper method to parse branch data
  Branch parseBranch(Map<String, dynamic> json) => Branch.fromJson(json);

  @override
  String get endpoint => 'branches';

  @override
  Branch fromJson(Map<String, dynamic> json) {
    return Branch.fromJson(json);
  }

  @override
  Map<String, dynamic> toJson(Branch item) {
    return item.toJson();
  }
}
