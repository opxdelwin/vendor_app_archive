import '../../services/api_client.dart';
import 'class.dart';

class SuggestedDeliveryRouteRepository {
  // Get all suggested delivery routes for a branch
  Future<ApiResponse> getRoutesByBranch(
    String branchId, {
    int page = 1,
    int limit = 20,
  }) async {
    return await ApiClient.get(
      'suggested-delivery-routes/branch/$branchId',
      queryParams: {
        'page': page.toString(),
        'limit': limit.toString(),
      },
    );
  }

  // Get routes assigned to a specific delivery agent
  Future<ApiResponse> getRoutesByDeliveryAgent(
    String deliveryAgentId, {
    int page = 1,
    int limit = 20,
  }) async {
    return await ApiClient.get(
      'suggested-delivery-routes/delivery-agent/$deliveryAgentId',
      queryParams: {
        'page': page.toString(),
        'limit': limit.toString(),
      },
    );
  }

  // Get a specific suggested delivery route by ID
  Future<ApiResponse> getRoute(String routeId) async {
    return await ApiClient.get('suggested-delivery-routes/$routeId');
  }

  // Create a new suggested delivery route
  Future<ApiResponse> createRoute(Map<String, dynamic> routeData) async {
    return await ApiClient.post('suggested-delivery-routes', routeData);
  }

  // Update an existing route
  Future<ApiResponse> updateRoute(
    String routeId,
    Map<String, dynamic> updates,
  ) async {
    return await ApiClient.put('suggested-delivery-routes/$routeId', updates);
  }

  // Delete a route
  Future<ApiResponse> deleteRoute(String routeId) async {
    return await ApiClient.delete('suggested-delivery-routes/$routeId');
  }

  // Add order item to route
  Future<ApiResponse> addOrderItemToRoute(
    String routeId,
    String orderItemId,
    StopType stopType,
    String pickupAddressId,
    String deliveryAddressId,
  ) async {
    return await ApiClient.post(
      'suggested-delivery-routes/$routeId/order-items',
      {
        'orderItemId': orderItemId,
        'stopType': stopType.name,
        'pickupAddressId': pickupAddressId,
        'deliveryAddressId': deliveryAddressId,
      },
    );
  }

  // Remove order item from route
  Future<ApiResponse> removeOrderItemFromRoute(
    String routeId,
    String orderItemId,
    String pickupAddressId,
    String deliveryAddressId,
  ) async {
    final endpoint =
        'suggested-delivery-routes/$routeId/order-items/$orderItemId'
        '?pickupAddressId=$pickupAddressId'
        '&deliveryAddressId=$deliveryAddressId';
    return await ApiClient.delete(endpoint);
  }

  // Update route distances and timing
  Future<ApiResponse> updateRouteMetrics(
    String routeId, {
    int? totalDistanceMeters,
    int? estimatedTotalSeconds,
    int? travelDurationSeconds,
  }) async {
    final updates = <String, dynamic>{};

    if (totalDistanceMeters != null) {
      updates['totalDistanceMeters'] = totalDistanceMeters;
    }
    if (estimatedTotalSeconds != null) {
      updates['estimatedTotalSeconds'] = estimatedTotalSeconds;
    }
    if (travelDurationSeconds != null) {
      updates['travelDurationSeconds'] = travelDurationSeconds;
    }

    return await ApiClient.put(
        'suggested-delivery-routes/$routeId/metrics', updates);
  }

  // Update stop status
  Future<ApiResponse> updateStopStatus(
    String routeId,
    String stopId,
    StopStatus status,
  ) async {
    return await ApiClient.put(
      'suggested-delivery-routes/$routeId/stops/$stopId/status',
      {'status': status.name},
    );
  }

  // Get route optimization suggestions
  Future<ApiResponse> getOptimizedRoute(
    String branchId,
    List<String> orderItemIds,
  ) async {
    return await ApiClient.post(
      'suggested-delivery-routes/optimize',
      {
        'branchId': branchId,
        'orderItemIds': orderItemIds,
      },
    );
  }

  // Assign route to delivery agent
  Future<ApiResponse> assignRouteToAgent(
    String routeId,
    String deliveryAgentId,
  ) async {
    return await ApiClient.put(
      'suggested-delivery-routes/$routeId/assign',
      {'deliveryAgentId': deliveryAgentId},
    );
  }

  // Get routes with filters
  Future<ApiResponse> getRoutesWithFilters({
    String? branchId,
    String? deliveryAgentId,
    DateTime? startDate,
    DateTime? endDate,
    List<StopStatus>? stopStatuses,
    int page = 1,
    int limit = 20,
  }) async {
    final queryParams = <String, String>{
      'page': page.toString(),
      'limit': limit.toString(),
    };

    if (branchId != null) queryParams['branchId'] = branchId;
    if (deliveryAgentId != null) {
      queryParams['deliveryAgentId'] = deliveryAgentId;
    }
    if (startDate != null) {
      queryParams['startDate'] = startDate.toIso8601String();
    }
    if (endDate != null) queryParams['endDate'] = endDate.toIso8601String();
    if (stopStatuses != null && stopStatuses.isNotEmpty) {
      queryParams['stopStatuses'] = stopStatuses.map((s) => s.name).join(',');
    }

    return await ApiClient.get('suggested-delivery-routes',
        queryParams: queryParams);
  }

  // Get route analytics/summary
  Future<ApiResponse> getRouteSummary({
    String? branchId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final queryParams = <String, String>{};

    if (branchId != null) queryParams['branchId'] = branchId;
    if (startDate != null) {
      queryParams['startDate'] = startDate.toIso8601String();
    }
    if (endDate != null) queryParams['endDate'] = endDate.toIso8601String();

    return await ApiClient.get('suggested-delivery-routes/summary',
        queryParams: queryParams);
  }

  // Calculate route cost
  Future<ApiResponse> calculateRouteCost(String routeId) async {
    return await ApiClient.get('suggested-delivery-routes/$routeId/cost');
  }

  // Get Google Maps route URL
  Future<ApiResponse> getGoogleMapsUrl(String routeId) async {
    return await ApiClient.get(
        'suggested-delivery-routes/$routeId/google-maps-url');
  }

  // Validate route constraints (e.g., vehicle capacity)
  Future<ApiResponse> validateRoute(String routeId) async {
    return await ApiClient.post(
        'suggested-delivery-routes/$routeId/validate', {});
  }

  // Get nearby routes for optimization
  Future<ApiResponse> getNearbyRoutes(
    String routeId,
    double radiusInKm,
  ) async {
    return await ApiClient.get(
      'suggested-delivery-routes/$routeId/nearby',
      queryParams: {'radiusInKm': radiusInKm.toString()},
    );
  }

  // Helper method to parse suggested delivery route data
  SuggestedDeliveryRoute parseRoute(Map<String, dynamic> json) =>
      SuggestedDeliveryRoute.fromJson(json);

  // Helper method to parse list of routes
  List<SuggestedDeliveryRoute> parseRoutes(List<dynamic> jsonList) => jsonList
      .cast<Map<String, dynamic>>()
      .map((json) => SuggestedDeliveryRoute.fromJson(json))
      .toList();

  // Helper method to parse suggested stop data
  SuggestedStop parseStop(Map<String, dynamic> json) =>
      SuggestedStop.fromJson(json);

  // Helper method to parse list of stops
  List<SuggestedStop> parseStops(List<dynamic> jsonList) => jsonList
      .cast<Map<String, dynamic>>()
      .map((json) => SuggestedStop.fromJson(json))
      .toList();
}
