import 'package:mysanji_vendor_app/shared/repositories/order/class.dart';
import 'package:mysanji_vendor_app/shared/repositories/order_item/class.dart';
import 'package:mysanji_vendor_app/shared/services/api_client.dart';

class OrderRepository extends BaseRepository<Order> {
  // Core API Endpoints matching the provided cURL commands

  // GET /v1/orders - Get all orders with filtering, search, and sorting
  Future<ApiResponse> getAllOrders({
    String? filter,
    String? search,
    String? sort,
    int page = 1,
    int limit = 20,
  }) async {
    final params = <String, String>{
      'page': page.toString(),
      'limit': limit.toString(),
    };

    if (filter != null && filter.isNotEmpty) {
      params['filter'] = filter;
    }
    if (search != null && search.isNotEmpty) {
      params['search'] = search;
    }
    if (sort != null && sort.isNotEmpty) {
      params['sort'] = sort;
    }

    return await ApiClient.get('orders', queryParams: params);
  }

  // POST /v1/orders - Create a new order
  Future<ApiResponse> createOrder({
    required String customerId,
    required String addressId,
    required List<OrderItemRequest> items,
  }) async {
    final orderData = {
      'customerId': customerId,
      'addressId': addressId,
      'items': items.map((item) => item.toJson()).toList(),
    };

    return await ApiClient.post('orders', orderData);
  }

  // GET /v1/orders/{id} - Get order by ID
  Future<ApiResponse> getOrder(String orderId) async {
    return await ApiClient.get('orders/$orderId');
  }

  // DELETE /v1/orders/{id} - Delete order
  Future<ApiResponse> deleteOrder(String orderId) async {
    return await ApiClient.delete('orders/$orderId');
  }

  // PATCH /v1/orders/{id} - Update order
  Future<ApiResponse> updateOrder(
    String orderId, {
    String? customerId,
    String? addressId,
    List<OrderItemRequest>? items,
  }) async {
    final updates = <String, dynamic>{};

    if (customerId != null) updates['customerId'] = customerId;
    if (addressId != null) updates['addressId'] = addressId;
    if (items != null) {
      updates['items'] = items.map((item) => item.toJson()).toList();
    }

    return await ApiClient.patch('orders/$orderId', updates);
  }

  // Additional helper methods for common operations

  // Get orders by status using enum
  Future<ApiResponse> getOrdersByStatus(OrderStatus status) async {
    return await getAllOrders(filter: 'status:${status.name}');
  }

  // Get orders by customer ID
  Future<ApiResponse> getOrdersByCustomer(String customerId) async {
    return await getAllOrders(filter: 'customerId:$customerId');
  }

  // Get orders by branch ID
  Future<ApiResponse> getOrdersByBranch(String branchId) async {
    return await getAllOrders(filter: 'branchId:$branchId');
  }

  // Get orders by delivery agent ID
  Future<ApiResponse> getOrdersByDeliveryAgent(String deliveryAgentId) async {
    return await getAllOrders(filter: 'deliveryAgentId:$deliveryAgentId');
  }

  // Search orders by display ID or customer name
  Future<ApiResponse> searchOrders(String query) async {
    return await getAllOrders(search: query);
  }

  // Get orders sorted by date (newest first)
  Future<ApiResponse> getOrdersSortedByDate({bool ascending = false}) async {
    return await getAllOrders(
        sort: ascending ? 'createdAt:asc' : 'createdAt:desc');
  }

  // Get orders sorted by total amount
  Future<ApiResponse> getOrdersSortedByAmount({bool ascending = true}) async {
    return await getAllOrders(
        sort: ascending ? 'totalAmount:asc' : 'totalAmount:desc');
  }

  // Get today's orders
  Future<ApiResponse> getTodaysOrders() async {
    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    return await getAllOrders(
        filter:
            'createdAt:${startOfDay.toIso8601String()},${endOfDay.toIso8601String()}');
  }

  // Get orders by date range
  Future<ApiResponse> getOrdersByDateRange(DateTime start, DateTime end) async {
    return await getAllOrders(
        filter:
            'createdAt:${start.toIso8601String()},${end.toIso8601String()}');
  }

  // Get orders by cancellation reason
  Future<ApiResponse> getOrdersByCancellationReason(
      CancellationReason reason) async {
    return await getAllOrders(
        filter:
            'status:${OrderStatus.CANCELLED.name},cancellationReason:${reason.name}');
  }

  // Helper method to parse order data
  Order parseOrder(Map<String, dynamic> json) => Order.fromJson(json);

  @override
  // TODO: implement endpoint
  String get endpoint => 'orders';

  @override
  Order fromJson(Map<String, dynamic> json) {
    return Order.fromJson(json);
  }

  @override
  Map<String, dynamic> toJson(Order item) {
    return item.toJson();
  }
}

// Helper class for order item requests
class OrderItemRequest {
  final String productId;
  final double quantity;

  OrderItemRequest({
    required this.productId,
    required this.quantity,
  });

  Map<String, dynamic> toJson() => {
        'productId': productId,
        'quantity': quantity,
      };

  factory OrderItemRequest.fromJson(Map<String, dynamic> json) =>
      OrderItemRequest(
        productId: json['productId'] ?? '',
        quantity: (json['quantity'] ?? 0).toDouble(),
      );
}
