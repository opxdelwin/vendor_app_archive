import 'dart:convert';
import 'api_manager.dart';
export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class FirebaseFunctionGroup {
  static String baseUrl =
      'https://us-central1-mysanji-v2-dev.cloudfunctions.net/app';
}

class SyncPackageStatus {
  static Future<ApiCallResponse> call({
    required String branchCode,
    required String orderId,
  }) async {
    final ffApiRequestBody = jsonEncode({
      "branch_code": branchCode,
      "order_id": orderId,
    });

    return ApiManager.instance.makeApiCall(
      callName: 'syncPackages',
      apiUrl: '${FirebaseFunctionGroup.baseUrl}/syncPackages',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      alwaysAllowBody: false,
    );
  }
}

class RunReportCall {
  static Future<ApiCallResponse> call({
    String? vendorId = '',
    String? branchId = '',
    String? fromTime = '',
    String? toTime = '',
  }) async {
    final ffApiRequestBody = '''
{
  "vendorId": "$vendorId",
  "branchId": "$branchId",
  "fromTime": "$fromTime",
  "toTime": "$toTime"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'runReport',
      apiUrl: 'https://us-central1-eyal-9b5f3.cloudfunctions.net/app/runReport',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      alwaysAllowBody: false,
    );
  }
}

class CustomerCareNumber {
  static Future<ApiCallResponse> call({
    String? branchCode = '',
  }) async {
    final ffApiRequestBody = {
      "branch_code": branchCode,
    };
    return ApiManager.instance.makeApiCall(
      callName: 'checkCustomerCareNumber',
      apiUrl: '${FirebaseFunctionGroup.baseUrl}/checkCustomerCareNumber',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: jsonEncode(ffApiRequestBody),
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list);
  } catch (_) {
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar);
  } catch (_) {
    return isList ? '[]' : '{}';
  }
}
