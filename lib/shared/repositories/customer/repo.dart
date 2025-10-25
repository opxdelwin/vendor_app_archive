import '../../services/api_client.dart';
import 'class.dart';

class CustomerRepository extends BaseRepository<Customer> {
  // Get customer by ID
  Future<ApiResponse> getCustomer(String customerId) async {
    return await ApiClient.get('customers/$customerId');
  }

  // Get all customers with pagination
  Future<ApiResponse> getAllCustomers({
    int page = 1,
    int limit = 20,
    String? search,
    bool? isActive,
  }) async {
    final params = <String, String>{
      'page': page.toString(),
      'limit': limit.toString(),
    };

    if (search != null && search.isNotEmpty) {
      params['search'] = search;
    }
    if (isActive != null) {
      params['isActive'] = isActive.toString();
    }

    return await ApiClient.get('customers', queryParams: params);
  }

  // Create a new customer
  Future<ApiResponse> createCustomer(Map<String, dynamic> customerData) async {
    return await ApiClient.post('customers', customerData);
  }

  // Update customer
  Future<ApiResponse> updateCustomer(
      String customerId, Map<String, dynamic> updates) async {
    return await ApiClient.put('customers/$customerId', updates);
  }

  // Delete customer (soft delete)
  Future<ApiResponse> deleteCustomer(String customerId) async {
    return await ApiClient.put('customers/$customerId', {'isActive': false});
  }

  // Search customers by email or phone
  Future<ApiResponse> searchCustomers(String query) async {
    return await ApiClient.get('customers/search?q=$query');
  }

  // Get customer orders
  Future<ApiResponse> getCustomerOrders(
    String customerId, {
    int page = 1,
    int limit = 20,
  }) async {
    return await ApiClient.get(
        'customers/$customerId/orders?page=$page&limit=$limit');
  }

  // Get customer addresses
  Future<ApiResponse> getCustomerAddresses(String customerId) async {
    return await ApiClient.get('customers/$customerId/addresses');
  }

  // Add address to customer
  Future<ApiResponse> addCustomerAddress(
      String customerId, Map<String, dynamic> addressData) async {
    return await ApiClient.post('customers/$customerId/addresses', addressData);
  }

  // Update customer status
  Future<ApiResponse> updateCustomerStatus(
      String customerId, bool isActive) async {
    return await ApiClient.put(
        'customers/$customerId/status', {'isActive': isActive});
  }

  // Helper method to parse customer data
  Customer parseCustomer(Map<String, dynamic> json) => Customer.fromJson(json);

  @override
  String get endpoint => 'customers';

  @override
  Customer fromJson(Map<String, dynamic> json) {
    return Customer.fromJson(json);
  }

  @override
  Map<String, dynamic> toJson(Customer item) {
    return item.toJson();
  }
}
