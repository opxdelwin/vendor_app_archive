import '../../services/api_client.dart';
import 'class.dart';

class OrderItemRepository {
  // Get order items by order ID
  Future<ApiResponse> getOrderItems(String orderId) async {
    return await ApiClient.get('orders/$orderId/items');
  }

  // Get specific order item
  Future<ApiResponse> getOrderItem(String itemId) async {
    return await ApiClient.get('order-items/$itemId');
  }

  // Add item to order
  Future<ApiResponse> addOrderItem(Map<String, dynamic> itemData) async {
    return await ApiClient.post('order-items', itemData);
  }

  // Update order item
  Future<ApiResponse> updateOrderItem(
      String itemId, Map<String, dynamic> updates) async {
    return await ApiClient.put('order-items/$itemId', updates);
  }

  // Remove item from order
  Future<ApiResponse> removeOrderItem(String itemId) async {
    return await ApiClient.delete('order-items/$itemId');
  }

  // Update item quantity
  Future<ApiResponse> updateQuantity(String itemId, int quantity) async {
    final totalPrice = await _calculateTotalPrice(itemId, quantity);
    return await ApiClient.put('order-items/$itemId', {
      'quantity': quantity,
      'totalPrice': totalPrice,
    });
  }

  // Update item customizations
  Future<ApiResponse> updateCustomizations(
      String itemId, Map<String, dynamic> customizations) async {
    return await ApiClient.put('order-items/$itemId', {
      'customizations': customizations,
    });
  }

  // Get items by product ID
  Future<ApiResponse> getItemsByProduct(
    String productId, {
    int page = 1,
    int limit = 20,
  }) async {
    return await ApiClient.get(
        'order-items/product/$productId?page=$page&limit=$limit');
  }

  // Get order items summary for analytics
  Future<ApiResponse> getOrderItemsSummary({
    DateTime? startDate,
    DateTime? endDate,
    String? branchId,
  }) async {
    final params = <String, String>{};

    if (startDate != null) {
      params['startDate'] = startDate.toIso8601String();
    }
    if (endDate != null) {
      params['endDate'] = endDate.toIso8601String();
    }
    if (branchId != null) {
      params['branchId'] = branchId;
    }

    return await ApiClient.get('order-items/summary', queryParams: params);
  }

  // Calculate order total from items
  Future<ApiResponse> calculateOrderTotal(String orderId) async {
    return await ApiClient.get('orders/$orderId/total');
  }

  // Helper method to calculate total price for an item
  Future<double> _calculateTotalPrice(String itemId, int quantity) async {
    final response = await ApiClient.get('order-items/$itemId');
    if (response.success) {
      final item = response.data as Map<String, dynamic>;
      final price = (item['price'] ?? 0).toDouble();
      return price * quantity;
    }
    return 0.0;
  }

  // Helper method to parse order item data
  OrderItem parseOrderItem(Map<String, dynamic> json) =>
      OrderItem.fromJson(json);
}
