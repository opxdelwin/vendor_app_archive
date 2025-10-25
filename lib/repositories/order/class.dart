import '../admin_data/class.dart';
import '../address/class.dart';
import '../order_item/class.dart';

// Enums matching Spring Boot
enum OrderStatus {
  NEW,
  PACKED,
  PICKED,
  DELIVERED,
  CANCELLED,
}

// Updated Order class matching Spring Boot structure
class Order {
  final String id;
  final String displayId;
  final String customerId;
  final String branchId;
  final CancellationReason? cancellationReason;
  final Address deliveryAddress;
  final String? deliveryAgentId;
  final OrderStatus status;
  final double totalSellingAmount;
  final double totalPurchaseAmount;
  final Set<String> orderItemIds;
  final double totalWeight;
  final AdminData? adminData;

  Order({
    required this.id,
    required this.displayId,
    required this.customerId,
    required this.branchId,
    this.cancellationReason,
    required this.deliveryAddress,
    this.deliveryAgentId,
    required this.status,
    required this.totalSellingAmount,
    required this.totalPurchaseAmount,
    required this.orderItemIds,
    required this.totalWeight,
    this.adminData,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] ?? json['_id'] ?? '',
      displayId: json['display_id'] ?? json['displayId'] ?? '',
      customerId: json['customer_id'] ?? json['customerId'] ?? '',
      branchId: json['branch_id'] ?? json['branchId'] ?? '',
      cancellationReason: json['cancellation_reason'] != null ||
              json['cancellationReason'] != null
          ? _parseCancellationReason(
              json['cancellation_reason'] ?? json['cancellationReason'])
          : null,
      deliveryAddress: Address.fromJson(
          json['delivery_address'] ?? json['deliveryAddress'] ?? {}),
      deliveryAgentId: json['delivery_agent_id'] ?? json['deliveryAgentId'],
      status: _parseOrderStatus(json['status'] ?? 'NEW'),
      totalSellingAmount:
          (json['total_selling_amount'] ?? json['totalSellingAmount'] ?? 0)
              .toDouble(),
      totalPurchaseAmount:
          (json['total_purchase_amount'] ?? json['totalPurchaseAmount'] ?? 0)
              .toDouble(),
      orderItemIds: Set<String>.from(
          json['order_item_ids'] ?? json['orderItemIds'] ?? []),
      totalWeight:
          (json['total_weight'] ?? json['totalWeight'] ?? 0).toDouble(),
      adminData: json['admin_data'] != null || json['adminData'] != null
          ? AdminData.fromJson(json['admin_data'] ?? json['adminData'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'display_id': displayId,
        'customer_id': customerId,
        'branch_id': branchId,
        if (cancellationReason != null)
          'cancellation_reason': cancellationReason!.name,
        'delivery_address': deliveryAddress.toJson(),
        if (deliveryAgentId != null) 'delivery_agent_id': deliveryAgentId,
        'status': status.name,
        'total_selling_amount': totalSellingAmount,
        'total_purchase_amount': totalPurchaseAmount,
        'order_item_ids': orderItemIds.toList(),
        'total_weight': totalWeight,
        // adminData is JsonIgnore in Spring Boot, so exclude from toJson
      };

  // Recalculate totals method matching Spring Boot
  void recalculateTotals(List<OrderItem> items) {
    if (items.isEmpty) {
      return;
    }
    // Since fields are final, we can't modify them directly.
    // In Spring Boot, it sets the totals.
    // This method would need to be used in a copyWith or similar.
  }

  double calculateTotalSellingAmount(List<OrderItem> items) {
    return items
        .where((item) => item.status != OrderStatus.CANCELLED)
        .map((item) {
      double itemTotal = (item.product.pricing?.selling ?? 1) * item.quantity;
      if (item.cutOption != null) {
        itemTotal += item.cutOption!.price * item.quantity;
      }
      return itemTotal;
    }).fold(0.0, (sum, item) => sum + item);
  }

  double calculateTotalPurchaseAmount(List<OrderItem> items) {
    return items
        .where((item) => item.status != OrderStatus.CANCELLED)
        .map((item) {
      double itemTotal = (item.product.pricing?.purchase ?? 1) * item.quantity;
      if (item.cutOption != null) {
        itemTotal += item.cutOption!.price * item.quantity;
      }
      return itemTotal;
    }).fold(0.0, (sum, item) => sum + item);
  }

  double calculateTotalWeight(List<OrderItem> items) {
    return items
        .where((item) => item.status != OrderStatus.CANCELLED)
        .map((item) => item.product.weightPerUnit * item.quantity)
        .fold(0.0, (sum, item) => sum + item);
  }

  // Copy with method for updates
  Order copyWith({
    String? id,
    String? displayId,
    String? customerId,
    String? branchId,
    CancellationReason? cancellationReason,
    Address? deliveryAddress,
    String? deliveryAgentId,
    OrderStatus? status,
    double? totalSellingAmount,
    double? totalPurchaseAmount,
    Set<String>? orderItemIds,
    double? totalWeight,
    AdminData? adminData,
  }) {
    return Order(
      id: id ?? this.id,
      displayId: displayId ?? this.displayId,
      customerId: customerId ?? this.customerId,
      branchId: branchId ?? this.branchId,
      cancellationReason: cancellationReason ?? this.cancellationReason,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      deliveryAgentId: deliveryAgentId ?? this.deliveryAgentId,
      status: status ?? this.status,
      totalSellingAmount: totalSellingAmount ?? this.totalSellingAmount,
      totalPurchaseAmount: totalPurchaseAmount ?? this.totalPurchaseAmount,
      orderItemIds: orderItemIds ?? this.orderItemIds,
      totalWeight: totalWeight ?? this.totalWeight,
      adminData: adminData ?? this.adminData,
    );
  }

  // Helper methods for enum parsing
  static OrderStatus _parseOrderStatus(String status) {
    try {
      return OrderStatus.values.firstWhere(
        (e) => e.name.toLowerCase() == status.toLowerCase(),
        orElse: () => OrderStatus.NEW,
      );
    } catch (e) {
      return OrderStatus.NEW;
    }
  }

  static CancellationReason _parseCancellationReason(String reason) {
    try {
      return CancellationReason.values.firstWhere(
        (e) => e.name.toLowerCase() == reason.toLowerCase(),
        orElse: () => CancellationReason.OTHER,
      );
    } catch (e) {
      return CancellationReason.OTHER;
    }
  }
}
