import 'package:mysanji_vendor_app/shared/repositories/address/class.dart';
import 'package:mysanji_vendor_app/shared/repositories/order_item/class.dart';

// Enums
enum StopType {
  PICKUP,
  DELIVERY,
}

enum StopStatus {
  PENDING,
  IN_PROGRESS,
  COMPLETED,
  CANCELLED,
}

// SuggestedStop class
class SuggestedStop {
  final String id;
  final String description;
  final Address address;
  final StopType type;
  final Set<String> orderItemIds;
  final StopStatus status;

  SuggestedStop({
    required this.id,
    required this.description,
    required this.address,
    required this.type,
    required this.orderItemIds,
    required this.status,
  });

  factory SuggestedStop.fromJson(Map<String, dynamic> json) => SuggestedStop(
        id: json['id'] ?? '',
        description: json['description'] ?? '',
        address: Address.fromJson(json['address'] ?? {}),
        type: StopType.values.firstWhere(
          (e) =>
              e.name.toLowerCase() == (json['type'] ?? 'PICKUP').toLowerCase(),
          orElse: () => StopType.PICKUP,
        ),
        orderItemIds: Set<String>.from(json['orderItemIds'] ?? []),
        status: StopStatus.values.firstWhere(
          (e) =>
              e.name.toLowerCase() ==
              (json['status'] ?? 'PENDING').toLowerCase(),
          orElse: () => StopStatus.PENDING,
        ),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'description': description,
        'address': address.toJson(),
        'type': type.name,
        'orderItemIds': orderItemIds.toList(),
        'status': status.name,
      };

  SuggestedStop copyWith({
    String? id,
    String? description,
    Address? address,
    StopType? type,
    Set<String>? orderItemIds,
    StopStatus? status,
  }) {
    return SuggestedStop(
      id: id ?? this.id,
      description: description ?? this.description,
      address: address ?? this.address,
      type: type ?? this.type,
      orderItemIds: orderItemIds ?? this.orderItemIds,
      status: status ?? this.status,
    );
  }
}

// SuggestedDeliveryRoute class
class SuggestedDeliveryRoute {
  final String id;
  final String deliveryAgentId;
  final int totalDistanceMeters;
  final int estimatedTotalSeconds;
  final int travelDurationSeconds;
  final int performedShipmentCount;
  final String branchId;
  final String googleMapsRoute;
  final Map<String, int> maxLoadByType;
  final double routeTotalCost;
  final Map<String, SuggestedStop> stops;
  final Set<String> orderItemIds;

  SuggestedDeliveryRoute({
    required this.id,
    required this.deliveryAgentId,
    required this.totalDistanceMeters,
    required this.estimatedTotalSeconds,
    required this.travelDurationSeconds,
    required this.performedShipmentCount,
    required this.branchId,
    this.googleMapsRoute = "https://www.google.com/maps/dir/",
    Map<String, int>? maxLoadByType,
    required this.routeTotalCost,
    Map<String, SuggestedStop>? stops,
    Set<String>? orderItemIds,
  })  : maxLoadByType = maxLoadByType ?? {},
        stops = stops ?? {},
        orderItemIds = orderItemIds ?? {};

  factory SuggestedDeliveryRoute.fromJson(Map<String, dynamic> json) {
    // Convert stops from JSON
    final stopsJson = json['stops'] as Map<String, dynamic>? ?? {};
    final stopsMap = <String, SuggestedStop>{};
    stopsJson.forEach((key, value) {
      stopsMap[key] = SuggestedStop.fromJson(value as Map<String, dynamic>);
    });

    // Convert maxLoadByType from JSON
    final maxLoadJson = json['maxLoadByType'] as Map<String, dynamic>? ?? {};
    final maxLoadMap = <String, int>{};
    maxLoadJson.forEach((key, value) {
      maxLoadMap[key] = (value as num).toInt();
    });

    return SuggestedDeliveryRoute(
      id: json['id'] ?? json['_id'] ?? '',
      deliveryAgentId: json['deliveryAgentId'] ?? '',
      totalDistanceMeters: (json['totalDistanceMeters'] ?? 0).toInt(),
      estimatedTotalSeconds: (json['estimatedTotalSeconds'] ?? 0).toInt(),
      travelDurationSeconds: (json['travelDurationSeconds'] ?? 0).toInt(),
      performedShipmentCount: (json['performedShipmentCount'] ?? 0).toInt(),
      branchId: json['branchId'] ?? '',
      googleMapsRoute:
          json['googleMapsRoute'] ?? "https://www.google.com/maps/dir/",
      maxLoadByType: maxLoadMap,
      routeTotalCost: (json['routeTotalCost'] ?? 0.0).toDouble(),
      stops: stopsMap,
      orderItemIds: Set<String>.from(json['orderItemIds'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    // Convert stops to JSON
    final stopsJson = <String, dynamic>{};
    stops.forEach((key, value) {
      stopsJson[key] = value.toJson();
    });

    // Convert maxLoadByType to JSON
    final maxLoadJson = <String, dynamic>{};
    maxLoadByType.forEach((key, value) {
      maxLoadJson[key] = value;
    });

    return {
      'deliveryAgentId': deliveryAgentId,
      'totalDistanceMeters': totalDistanceMeters,
      'estimatedTotalSeconds': estimatedTotalSeconds,
      'travelDurationSeconds': travelDurationSeconds,
      'performedShipmentCount': performedShipmentCount,
      'branchId': branchId,
      'googleMapsRoute': googleMapsRoute,
      'maxLoadByType': maxLoadJson,
      'routeTotalCost': routeTotalCost,
      'stops': stopsJson,
      'orderItemIds': orderItemIds.toList(),
    };
  }

  // Business logic methods (matching Java implementation)
  bool containsOrderItem(String orderItemId) {
    return orderItemIds.contains(orderItemId);
  }

  Set<String> getOrderItemIds() {
    return Set.unmodifiable(orderItemIds);
  }

  SuggestedStop? addOrderItem(
    OrderItem orderItem,
    StopType type,
    Address pickupAddress,
    Address deliveryAddress,
  ) {
    final address = type == StopType.PICKUP ? pickupAddress : deliveryAddress;

    // Create or get existing stop
    final stop = stops[address.id] ?? _createStop(orderItem, address, type);

    // Add order item to stop
    final updatedStop = stop.copyWith(
      orderItemIds: {...stop.orderItemIds, orderItem.id},
    );

    // Update the stops map
    final updatedStops = Map<String, SuggestedStop>.from(stops);
    updatedStops[address.id] = updatedStop;

    // Update order item IDs
    final updatedOrderItemIds = Set<String>.from(orderItemIds);
    updatedOrderItemIds.add(orderItem.id);

    return updatedStop;
  }

  void removeOrderItem(
    OrderItem item,
    Address pickupAddress,
    Address deliveryAddress,
  ) {
    final itemId = item.id;
    if (!orderItemIds.contains(itemId)) {
      throw Exception("Order item does not exist in the route");
    }

    final updatedStops = Map<String, SuggestedStop>.from(stops);
    final updatedOrderItemIds = Set<String>.from(orderItemIds);

    // Remove from pickup stop
    if (stops.containsKey(pickupAddress.id)) {
      final stop = stops[pickupAddress.id]!;
      final updatedOrderItemIdsForStop = Set<String>.from(stop.orderItemIds);
      updatedOrderItemIdsForStop.remove(itemId);

      if (updatedOrderItemIdsForStop.isEmpty) {
        updatedStops.remove(pickupAddress.id);
      } else {
        updatedStops[pickupAddress.id] = stop.copyWith(
          orderItemIds: updatedOrderItemIdsForStop,
        );
      }
    }

    // Remove from delivery stop
    if (stops.containsKey(deliveryAddress.id)) {
      final stop = stops[deliveryAddress.id]!;
      final updatedOrderItemIdsForStop = Set<String>.from(stop.orderItemIds);
      updatedOrderItemIdsForStop.remove(itemId);

      if (updatedOrderItemIdsForStop.isEmpty) {
        updatedStops.remove(deliveryAddress.id);
      } else {
        updatedStops[deliveryAddress.id] = stop.copyWith(
          orderItemIds: updatedOrderItemIdsForStop,
        );
      }
    }

    updatedOrderItemIds.remove(itemId);
  }

  SuggestedStop _createStop(
      OrderItem orderItem, Address address, StopType type) {
    // Generate a simple UUID-like string
    final id = DateTime.now().millisecondsSinceEpoch.toString() +
        (address.id.hashCode % 1000).toString();

    final description = type == StopType.PICKUP
        ? "Pickup for ${orderItem.displayId}"
        : "Deliver for ${orderItem.displayId}";

    return SuggestedStop(
      id: id,
      description: description,
      address: address,
      type: type,
      orderItemIds: <String>{},
      status: StopStatus.PENDING,
    );
  }

  List<SuggestedStop> getStops() {
    return List.unmodifiable(stops.values);
  }

  // Copy with method for immutable updates
  SuggestedDeliveryRoute copyWith({
    String? id,
    String? deliveryAgentId,
    int? totalDistanceMeters,
    int? estimatedTotalSeconds,
    int? travelDurationSeconds,
    int? performedShipmentCount,
    String? branchId,
    String? googleMapsRoute,
    Map<String, int>? maxLoadByType,
    double? routeTotalCost,
    Map<String, SuggestedStop>? stops,
    Set<String>? orderItemIds,
  }) {
    return SuggestedDeliveryRoute(
      id: id ?? this.id,
      deliveryAgentId: deliveryAgentId ?? this.deliveryAgentId,
      totalDistanceMeters: totalDistanceMeters ?? this.totalDistanceMeters,
      estimatedTotalSeconds:
          estimatedTotalSeconds ?? this.estimatedTotalSeconds,
      travelDurationSeconds:
          travelDurationSeconds ?? this.travelDurationSeconds,
      performedShipmentCount:
          performedShipmentCount ?? this.performedShipmentCount,
      branchId: branchId ?? this.branchId,
      googleMapsRoute: googleMapsRoute ?? this.googleMapsRoute,
      maxLoadByType: maxLoadByType ?? this.maxLoadByType,
      routeTotalCost: routeTotalCost ?? this.routeTotalCost,
      stops: stops ?? this.stops,
      orderItemIds: orderItemIds ?? this.orderItemIds,
    );
  }
}
