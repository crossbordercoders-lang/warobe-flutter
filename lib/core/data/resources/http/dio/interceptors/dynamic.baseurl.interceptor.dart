import 'package:dio/dio.dart';
import 'package:wardrobe_flutter/core/data/models/setup.model.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dio/dio.client.dart';
import 'package:wardrobe_flutter/core/data/resources/storage/dao/auth.dao.dart';

import 'interceptor_manager.dart';

///
/// [DynamicBaseUrlInterceptor]
///
class DynamicBaseUrlInterceptor with CanInterceptorEvent<String> {
  ///
  /// [AuthDAO]
  ///
  final AuthDAO? authDAO;

  ///
  /// [dioClient]
  ///
  final DioClient? dioClient;

  ///
  /// Constructor
  ///
  DynamicBaseUrlInterceptor(this.authDAO, this.dioClient) {
    _registerInterceptor();
  }

  Future<void> _onRequestInterceptor(
    RequestOptions options,
    RequestInterceptorHandler requestInterceptorHandler,
  ) async {
    final Setup? setup = await authDAO?.getSetup();

    if (setup != null) {
      options.baseUrl = '${setup.soExpUrl}/';
    }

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
