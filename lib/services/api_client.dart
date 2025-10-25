// Clean API layer to replace all Firebase dependencies
// This will be your single source of truth for data operations

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mysanji_vendor_app/flutter_flow/logger.dart';

class ApiClient {
  static const String baseUrl =
      'https://dev-sun-core-414875286930.asia-south1.run.app/v1';

  static Future<Map<String, String>> _getHeaders() async {
    // final token = await TokenStorage.getToken();
    const token =
        "eyJhbGciOiJSUzI1NiIsImtpZCI6IjlkMjEzMGZlZjAyNTg3ZmQ4ODYxODg2OTgyMjczNGVmNzZhMTExNjUiLCJ0eXAiOiJKV1QifQ.eyJpc3MiOiJodHRwczovL3NlY3VyZXRva2VuLmdvb2dsZS5jb20vbXlzYW5qaS1kZXYtZDA2OGMiLCJhdWQiOiJteXNhbmppLWRldi1kMDY4YyIsImF1dGhfdGltZSI6MTc2MTMwOTg5MiwidXNlcl9pZCI6IkNIUzlkNFhxeUFOS2ttZGM0QXI4S2JqaGg2dzIiLCJzdWIiOiJDSFM5ZDRYcXlBTktrbWRjNEFyOEtiamhoNncyIiwiaWF0IjoxNzYxMzA5ODkyLCJleHAiOjE3NjEzMTM0OTIsImVtYWlsIjoidGVzdHVzZXJAZ21haWwuY29tIiwiZW1haWxfdmVyaWZpZWQiOmZhbHNlLCJmaXJlYmFzZSI6eyJpZGVudGl0aWVzIjp7ImVtYWlsIjpbInRlc3R1c2VyQGdtYWlsLmNvbSJdfSwic2lnbl9pbl9wcm92aWRlciI6InBhc3N3b3JkIn19.Ogoiil2IDVHCy4I9Ha-x4Ikt3naEQrFY6Ie6cmllqEZ_mdBlZfvetdZOLP2rszQmGmNP3nPzGGSfphv5YaPlTsBDq_V9zgdB3dONDlBHtGYzzUs972knWJ5KTQaMYxvWtGZjQzYTAurAg1HLHH5RBBIhfocF_Ja87dCViz7dV-g3tzF8kAIcQKHnx1Y18JR9zDemTJ8NQjpkg5KmIlZNVTau2Uzf5JH9vdkMjLtxo3tRLhS9lpUm08NykXHM88J9Wh8-MBdxbt6Tac6C9FUQaeq7wGkJqzsOK0DbuAIHA0vjseCj2Nrq9y7-cbvfo0JmoIfgWcrmav1NGWIuqSwJdg";
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  // Generic API request method
  static Future<ApiResponse> _request(
    String method,
    String endpoint, {
    Map<String, dynamic>? body,
    Map<String, String>? queryParams,
  }) async {
    try {
      final headers = await _getHeaders();
      final uri = Uri.parse('$baseUrl/$endpoint').replace(
        queryParameters: queryParams,
      );

      http.Response response;
      switch (method.toUpperCase()) {
        case 'GET':
          response = await http.get(uri, headers: headers);
          break;
        case 'POST':
          response =
              await http.post(uri, headers: headers, body: json.encode(body));
          break;
        case 'PUT':
          response =
              await http.put(uri, headers: headers, body: json.encode(body));
          break;
        case 'DELETE':
          response = await http.delete(uri, headers: headers);
          break;
        default:
          throw Exception('Unsupported HTTP method: $method');
      }

      return ApiResponse.fromResponse(response);
    } catch (e) {
      Logger.e('API request error: $e');
      return ApiResponse(success: false, error: e.toString());
    }
  }

  // Convenience methods
  static Future<ApiResponse> get(
    String endpoint, {
    Map<String, String>? queryParams,
  }) =>
      _request('GET', endpoint, queryParams: queryParams);

  static Future<ApiResponse> post(String endpoint, Map<String, dynamic> body) =>
      _request('POST', endpoint, body: body);

  static Future<ApiResponse> put(String endpoint, Map<String, dynamic> body) =>
      _request('PUT', endpoint, body: body);

  static Future<ApiResponse> patch(
          String endpoint, Map<String, dynamic> body) =>
      _request('PATCH', endpoint, body: body);

  static Future<ApiResponse> delete(String endpoint) =>
      _request('DELETE', endpoint);
}

class ApiResponse {
  final bool success;
  final Map<String, dynamic>? data;
  final String? error;
  final int? statusCode;

  ApiResponse({
    required this.success,
    this.data,
    this.error,
    this.statusCode,
  });

  factory ApiResponse.fromResponse(http.Response response) {
    final success = response.statusCode >= 200 && response.statusCode < 300;
    if (!success && response.body.isEmpty) {
      return ApiResponse(
        success: false,
        error: 'Request failed with status: ${response.statusCode}',
        statusCode: response.statusCode,
      );
    }

    Map<String, dynamic>? data;

    try {
      data = json.decode(response.body) as Map<String, dynamic>?;
    } catch (e) {
      Logger.w('Failed to parse response JSON: $e');
    }

    return ApiResponse(
      success: success,
      data: data,
      error: success ? null : (data?['message'] ?? 'Request failed'),
      statusCode: response.statusCode,
    );
  }
}

// Repository pattern for each data type
abstract class BaseRepository<T> {
  String get endpoint;
  T fromJson(Map<String, dynamic> json);
  Map<String, dynamic> toJson(T item);

  Future<List<T>> getAll({Map<String, String>? filters}) async {
    final response = await ApiClient.get(endpoint, queryParams: filters);
    if (response.success && response.data != null) {
      final items = response.data!['data'] as List<dynamic>? ?? [];
      return items
          .map((item) => fromJson(item as Map<String, dynamic>))
          .toList();
    }
    throw Exception(response.error ?? 'Failed to fetch data');
  }

  Future<T?> getById(String id) async {
    final response = await ApiClient.get('$endpoint/$id');
    if (response.success && response.data != null) {
      return fromJson(response.data!['data'] as Map<String, dynamic>);
    }
    return null;
  }

  Future<T> update(String id, T item) async {
    final response = await ApiClient.put('$endpoint/$id', toJson(item));
    if (response.success && response.data != null) {
      return fromJson(response.data!['data'] as Map<String, dynamic>);
    }
    throw Exception(response.error ?? 'Failed to update item');
  }

  Future<void> delete(String id) async {
    final response = await ApiClient.delete('$endpoint/$id');
    if (!response.success) {
      throw Exception(response.error ?? 'Failed to delete item');
    }
  }

  Future<PaginatedResponse<T>> getPaginated({
    int page = 1,
    int limit = 20,
    Map<String, String>? filters,
  }) async {
    final queryParams = {
      'page': page.toString(),
      'size': limit.toString(),
      ...?filters,
    };

    final response = await ApiClient.get(endpoint, queryParams: queryParams);
    if (response.success && response.data != null) {
      final data = response.data!;
      final items = (data['data'] as List<dynamic>? ?? [])
          .map((item) => fromJson(item as Map<String, dynamic>))
          .toList();

      final pagination = data['pagination'] as Map<String, dynamic>? ?? {};

      return PaginatedResponse(
        items: items,
        currentPage: pagination['currentPage'] ?? page,
        totalPages: pagination['totalPages'] ?? 1,
        totalItems: pagination['totalItems'] ?? items.length,
        hasNext: pagination['hasNext'] ?? false,
      );
    }
    throw Exception(response.error ?? 'Failed to fetch paginated data');
  }
}

class PaginatedResponse<T> {
  final List<T> items;
  final int currentPage;
  final int totalPages;
  final int totalItems;
  final bool hasNext;

  PaginatedResponse({
    required this.items,
    required this.currentPage,
    required this.totalPages,
    required this.totalItems,
    required this.hasNext,
  });
}
