import 'package:dio/dio.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/app/kernel/application.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dio/dio.client.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dio/interceptors/refresh_token.interceptor.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/error.response.dart';
import 'package:wardrobe_flutter/core/data/resources/storage/dao/auth.dao.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';

import 'interceptor_manager.dart';

///
/// [AuthorizationBearerInterceptor]
///
class AuthorizationBearerInterceptor with CanInterceptorEvent<dynamic> {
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
  AuthorizationBearerInterceptor(this.authDAO, this.dioClient) {
    _registerInterceptor();
  }

  Future<void> _onRequestInterceptor(
    RequestOptions options,
    RequestInterceptorHandler requestInterceptorHandler,
  ) async {
    options.headers.addAll(<String, String>{'Accept': 'application/json'});
    final Map<String, dynamic> extraData = options.extra;
    // We check if this route doesn't need to be authenticated
    if (extraData.isNotEmpty &&
        extraData.containsKey(DioClient.extraDataAutenticateKey) &&
        extraData[DioClient.extraDataAutenticateKey] == false) {
      requestInterceptorHandler.next(options);
      return;
    }

    if (options.baseUrl == Application().parameters.serverUrl) {
      final AuthenticationService authenticationService =
          injector<AuthenticationService>();
      // Fetching access token from storage and adding it to the request
      final String? accessToken = authenticationService.authState.accessToken;
      if (accessToken != null) {
        final Map<String, String> headers = <String, String>{
          'Authorization': 'Bearer $accessToken',
        };
        options.headers.addAll(headers);
        // Emit event
        if (onEmit != null) onEmit!(AuthoriztionBearerInterceptorEvent());
      }
      requestInterceptorHandler.next(options);
    } else {
      requestInterceptorHandler.next(options);
    }
  }

  void _registerInterceptor() {
    dioClient!.interceptors.add(
      InterceptorsWrapper(
        onRequest: _onRequestInterceptor,
        onResponse:
            (Response<dynamic> response, ResponseInterceptorHandler handler) {
              // Do something with response data
              return handler.next(response); // continue
            },
        onError: (DioException error, ErrorInterceptorHandler handler) {
          if (error.response?.statusCode == 400 &&
              error.response?.requestOptions.path.contains('refresh-token') ==
                  true &&
              error.requestOptions.baseUrl ==
                  Application().parameters.serverUrl) {
            final errorResponse = ErrorResponse(
              error.requestOptions,
              error.response,
              error.type,
              error.error,
            );

            if (errorResponse.handleErrorResponse()?.contains(
                  'invalid_grant',
                ) ==
                true) {
              _emitLogOutEvent();
              return handler.reject(error); //continue
            }
            return handler.next(error); //continue
          }

          return handler.next(error); //continue
        },
      ),
    );
  }

  void _emitLogOutEvent() {
    if (onEmit != null) onEmit!(RefreshTokenInterceptorFailedEvent());
  }
}

///
/// Authorization Beare Event emitted when the authorization bearer token
/// is added on the headers of a request
///
class AuthoriztionBearerInterceptorEvent extends InterceptorEvent<dynamic> {}
