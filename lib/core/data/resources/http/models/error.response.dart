import 'dart:convert';

import 'package:dio/dio.dart';

/// ErrorResponse
class ErrorResponse extends DioException {
  ///
  ErrorResponse(
    /// Request info.
    RequestOptions requestOptions,

    /// Response info, it may be `null` if the request can't reach to
    /// the http server, for example, occurring a dns error, network is not available.
    Response<dynamic>? response,
    DioExceptionType type,

    /// The original error/exception object; It's usually not null when `type`
    /// is DioErrorType.DEFAULT
    dynamic error,
  ) : super(
        requestOptions: requestOptions,
        response: response,
        type: type,
        error: error,
      );

  ///
  /// Check if the errors in the response body has a property [field]
  ///
  bool hasErrorField(String field) {
    final Map<String, dynamic>? errorJson = errorResponseJson;
    if (errorJson != null && errorJson.containsKey('errors')) {
      return (errorJson['errors'] as Map<String, dynamic>).containsKey(field);
    }

    return false;
  }

  ///
  /// Check if it's a Dio timeout error
  ///
  bool get isTimeoutError => <DioExceptionType>[
    DioExceptionType.connectionTimeout,
    DioExceptionType.receiveTimeout,
    DioExceptionType.sendTimeout,
  ].contains(type);

  ///
  /// Get Dio error message
  ///
  String get dioErrorMessage => message.toString();

  ///
  /// Get error message
  ///
  String? get errorMessage {
    final Map<String, dynamic>? errorJson = errorResponseJson;
    if (errorJson != null && errorJson.containsKey('errors')) {
      final List<dynamic> errors = (errorJson['errors'] as Map<String, dynamic>)
          .values
          .toList();

      if (errors.isNotEmpty) {
        if (errors.first is List) {
          return errors.first.first.toString();
        }
      }
    }

    if ((statusCode == 422 ||
            statusCode == 400 ||
            statusCode == 401 ||
            statusCode == 402 ||
            statusCode == 403) &&
        errorJson != null &&
        (errorJson.containsKey('message') || errorJson.containsKey('error'))) {
      try {
        return errorJson['message'].toString();
      } catch (_) {
        return errorJson['error'].toString();
      }
    }

    return null;
  }

  ///
  /// Get error message as Map
  ///
  Map<String, dynamic>? get errorResponseJson {
    try {
      return response?.data != null
          ? (response!.data is String
                ? jsonDecode(response!.data as String) as Map<String, dynamic>
                : response!.data as Map<String, dynamic>)
          : null;
    } catch (e) {
      return null;
    }
  }

  ///
  /// Check if there's errors in response
  ///
  bool get hasErrors =>
      errorResponseJson != null && errorResponseJson!.containsKey('errors');

  ///
  /// Check if it's a Dio cancelled error
  ///
  bool get isCancelledError =>
      <dynamic>[DioExceptionType.cancel].contains(type);

  /// Get status code
  int? get statusCode => response?.statusCode;

  ///
  /// Get error message as String from dynamic response
  ///
  String? handleErrorResponse() {
    if (response != null) {
      if (response!.data == null) return null;
      dynamic jsonValue = response!.data;
      if ((jsonValue is List && jsonValue.isEmpty) ||
          (jsonValue is Iterable && jsonValue.isEmpty)) {
        return null;
      }
      Map<String, dynamic>? errorJson =
          (jsonValue is List || jsonValue is Iterable
                  ? jsonValue[0]
                  : jsonValue)
              as Map<String, dynamic>?;
      if (errorJson != null && errorJson.isNotEmpty) {
        // ✅ Case 1: { "data": { "message": "..." } }
        if (errorJson.containsKey('data') && errorJson['data'] != null) {
          final Map<String, dynamic> messageJson =
              errorJson['data'] as Map<String, dynamic>;
          if (messageJson.containsKey('message') &&
              messageJson['message'] != null &&
              messageJson['message'] is String) {
            return messageJson['message'] as String?;
          }
        }
        // ✅ Case 2: { "message": "..." }
        else if (errorJson.containsKey('message') &&
            errorJson['message'] != null &&
            errorJson['message'] is String) {
          return errorJson['message'] as String?;
        }
        // ✅ Case 3: { "error": "..." }
        else if (errorJson.containsKey('error') &&
            errorJson['error'] != null &&
            errorJson['error'] is String) {
          return errorJson['error'] as String?;
        }
        // ✅ Case 4: { "errors": { "field": ["..."] } }
        else if (errorJson.containsKey('errors') &&
            errorJson['errors'] is Map<String, dynamic>) {
          final Map<String, dynamic> errors =
              errorJson['errors'] as Map<String, dynamic>;
          if (errors.isNotEmpty) {
            final firstError = errors.values.first;
            if (firstError is List && firstError.isNotEmpty) {
              return firstError.first.toString();
            }
          }
        }
      }
    }
    return null;
  }
}
