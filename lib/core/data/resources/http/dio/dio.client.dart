import 'dart:io';

// ignore: uri_does_not_exist
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:wardrobe_flutter/app/kernel/application.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dio/platforms/dio.mobile.dart';

///
/// [DioClient]
///
@singleton
class DioClient extends DioPlatform {
  /// extraDataAutenticateKey
  ///
  /// use this key when you to tell that the request
  /// should add the authorization header or not
  ///
  /// without it the request will add the header
  static const String extraDataAutenticateKey = r'authenticate';

  /// extraDataRefreskTokenNotNeedKey
  ///
  /// use this key when you want to tell the request must
  /// execute the refresh token interceptor
  ///
  /// you can set to false for background request
  /// like Installation request
  static const String extraDataRefreskTokenNotNeedKey =
      r'refresh-token-not-need';

  ///
  /// Get default [BaseOptions]
  ///
  static BaseOptions baseOptions() =>
      BaseOptions()
        ..followRedirects = true
        ..baseUrl = Application().parameters.serverUrl!
        ..connectTimeout = const Duration(seconds: 60)
        ..maxRedirects = 5
        ..contentType = Headers.jsonContentType;

  ///
  /// Constructor
  ///
  DioClient() : super(baseOptions()) {
    _overrideBadCertificateCallback();
    interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: true,
        error: true,
        request: true,
        compact: false,
      ),
    );
  }

  ///
  /// Unlock
  ///
  void unlockAll() {}

  void _overrideBadCertificateCallback() {
    (HttpClientAdapter adapter) {
      if (adapter is IOHttpClientAdapter) {
        adapter.createHttpClient = () {
          HttpClient client = HttpClient();
          client.badCertificateCallback = (
            X509Certificate cert,
            String host,
            int port,
          ) {
            return Application().parameters.serverUrl != null &&
                Uri.parse(Application().parameters.serverUrl!).host == host;
          };
          return client;
        };
      }
    };
  }

  ///
  /// Make a new authenticated request with [options]
  ///
  Future<Response<dynamic>> authenticatedRequestWithOptions(
    RequestOptions options,
  ) {
    return request<dynamic>(
      options.path,
      queryParameters: options.queryParameters,
      data: options.data,
    );
  }
}
