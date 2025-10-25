// Enums
import 'package:mysanji_vendor_app/shared/repositories/admin_data/class.dart';
import 'package:mysanji_vendor_app/shared/repositories/cut_options/class.dart';
import 'package:mysanji_vendor_app/shared/repositories/order/class.dart';
import 'package:mysanji_vendor_app/shared/repositories/product/class.dart';

enum CancellationReason {
  CUSTOMER_REQUEST,
  VENDOR_REQUEST,
  OUT_OF_STOCK,
  DELIVERY_ISSUE,
  OTHER,
}

// OrderItem class
class OrderItem {
  final String id;
  final String displayId;
  final String branchId;
  final Product product;
  final CutOption? cutOption;
  final String vendorId;
  final String vendorAddressId;
  final String deliveryAgentId;
  final String orderId;
  final double quantity;
  final CancellationReason? cancellationReason;
  final OrderStatus status;
  final AdminData? adminData;

  OrderItem({
    required this.id,
    required this.displayId,
    required this.branchId,
    required this.product,
    this.cutOption,
    required this.vendorId,
    required this.vendorAddressId,
    required this.deliveryAgentId,
    required this.orderId,
    required this.quantity,
    this.cancellationReason,
    required this.status,
    this.adminData,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) => OrderItem(
        id: json['id'] ?? '',
        displayId: json['displayId'] ?? '',
        branchId: json['branchId'] ?? '',
        product: Product.fromJson(json['product'] ?? {}),
        cutOption: json['cutOption'] != null
            ? CutOption.fromJson(json['cutOption'])
            : null,
        vendorId: json['vendorId'] ?? '',
        vendorAddressId: json['vendorAddressId'] ?? '',
        deliveryAgentId: json['deliveryAgentId'] ?? '',
        orderId: json['orderId'] ?? '',
        quantity: (json['quantity'] ?? 0).toDouble(),
        cancellationReason: json['cancellationReason'] != null
            ? CancellationReason.values.firstWhere(
                (e) =>
                    e.name.toLowerCase() ==
                    json['cancellationReason'].toLowerCase(),
                orElse: () => CancellationReason.OTHER,
              )
            : null,
        status: OrderStatus.values.firstWhere(
          (e) =>
              e.name.toLowerCase() == (json['status'] ?? 'NEW').toLowerCase(),
          orElse: () => OrderStatus.NEW,
        ),
        adminData: json['adminData'] != null
            ? AdminData.fromJson(json['adminData'])
            : null,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'displayId': displayId,
        'branchId': branchId,
        'product': product.toJson(),
        if (cutOption != null) 'cutOption': cutOption!.toJson(),
        'vendorId': vendorId,
        'vendorAddressId': vendorAddressId,
        'deliveryAgentId': deliveryAgentId,
        'orderId': orderId,
        'quantity': quantity,
        if (cancellationReason != null)
          'cancellationReason': cancellationReason!.name,
        'status': status.name,
        if (adminData != null) 'adminData': adminData!.toJson(),
      };
}
