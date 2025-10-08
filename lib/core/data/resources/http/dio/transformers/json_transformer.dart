import 'dart:convert';

import 'package:dio/dio.dart';

/// Modern JSON transformer that parses responses in the background
/// using Dio's built-in isolate transformer.
class JsonTransformer extends BackgroundTransformer {
  JsonTransformer();

  /// Override only if you need custom decode logic
  @override
  Future<dynamic> transformResponse(
    RequestOptions options,
    ResponseBody response,
  ) async {
    final data = await super.transformResponse(options, response);

    if (data is String) {
      try {
        return jsonDecode(data);
      } catch (_) {
        // If it's not valid JSON, return the raw string
        return data;
      }
    }
    return data;
  }
}
