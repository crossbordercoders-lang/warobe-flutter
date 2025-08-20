import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dio/dio.client.dart';

///
/// [AuthorizationBasicInterceptor]
///
class AuthorizationBasicInterceptor {
  ///
  /// [dioClient]
  ///
  final DioClient? dioClient;

  ///
  /// Constructor
  ///
  AuthorizationBasicInterceptor(this.dioClient) {
    _registerInterceptor();
  }

  Future<void> _onRequestInterceptor(
    RequestOptions options,
    RequestInterceptorHandler requestInterceptorHandler,
  ) async {
    options.headers.addAll(<String, String>{'Accept': 'application/json'});
    requestInterceptorHandler.next(options);
  }

  void _registerInterceptor() {
    dioClient!.interceptors.add(
      InterceptorsWrapper(
        onRequest: _onRequestInterceptor,
        onResponse: (
          Response<dynamic> response,
          ResponseInterceptorHandler handler,
        ) {
          // Do something with response data
          return handler.next(response); // continue
        },
        onError: (DioException e, ErrorInterceptorHandler handler) {
          return handler.next(e); //continue
        },
      ),
    );
  }
}

/// [AuthBasicCredentials]
class AuthBasicCredentials {
  /// username
  final String username;

  /// password
  final String password;

  /// Constructor
  const AuthBasicCredentials({required this.username, required this.password});

  /// get header value
  String get header {
    return 'Basic ${base64Encode(utf8.encode('$username:$password'))}';
  }
}
