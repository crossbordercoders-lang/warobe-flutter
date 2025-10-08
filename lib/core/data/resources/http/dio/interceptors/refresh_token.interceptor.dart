import 'dart:async';

import 'package:dio/dio.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/app/kernel/application.dart';
import 'package:wardrobe_flutter/core/data/resources/storage/dao/auth.dao.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';

import '../dio.client.dart';
import 'interceptor_manager.dart';

///
/// [RefreshTokenInterceptor]
///
class RefreshTokenInterceptor extends InterceptorsWrapper
    with CanInterceptorEvent<void> {
  int _refreshTried = 0;

  ///
  /// [AuthDAO]
  ///
  final AuthDAO? authDAO;

  ///
  /// [dioClient]
  ///
  final DioClient? dioClient;

  // 👇 Single shared refresh operation (used by all pending requests)
  static Completer<bool>? _refreshCompleter;

  ///
  /// Constructor
  ///
  RefreshTokenInterceptor(this.authDAO, this.dioClient) {
    _registerInterceptor();
  }

  void _emitLogOutEvent() {
    if (onEmit != null) onEmit!(RefreshTokenInterceptorFailedEvent());
  }

  /// Handles the token refresh logic safely
  Future<bool> _handleRefreshToken() async {
    // If a refresh is already in progress, wait for it
    if (_refreshCompleter != null) {
      return _refreshCompleter!.future;
    }

    final completer = Completer<bool>();
    _refreshCompleter = completer;

    final AuthenticationService authenticationService =
        injector<AuthenticationService>();
    final String? refreshToken = await authenticationService.authDAO
        .getRefreshToken();

    if (refreshToken == null) {
      _emitLogOutEvent();
      completer.complete(false);
      _refreshCompleter = null;
      return false;
    }

    if (_refreshTried >= 3) {
      _refreshTried = 0;
      _emitLogOutEvent();
      completer.complete(false);
      _refreshCompleter = null;
      return false;
    }

    try {
      final bool succeed = await authenticationService.refreshToken();
      completer.complete(succeed);
      _refreshCompleter = null;

      if (!succeed) _emitLogOutEvent();
      return succeed;
    } on DioException {
      completer.complete(false);
      _refreshCompleter = null;
      _emitLogOutEvent();
      return false;
    }
  }

  Future<void> _onErrorInterceptor(
    DioException error,
    ErrorInterceptorHandler handler,
  ) async {
    final extraData = error.requestOptions.extra;
    if (extraData.isNotEmpty &&
        (!extraData.containsKey(DioClient.extraDataRefreskTokenNotNeedKey) ||
            extraData[DioClient.extraDataRefreskTokenNotNeedKey] == true)) {
      handler.next(error);
      return;
    }

    if (error.response?.statusCode == 401 &&
        error.requestOptions.baseUrl == Application().parameters.serverUrl) {
      try {
        final bool succeed = await _handleRefreshToken();

        if (succeed) {
          // ✅ Retry the original request with new token
          final response = await dioClient!.authenticatedRequestWithOptions(
            error.response!.requestOptions,
          );
          handler.resolve(response);
          return;
        } else {
          handler.reject(error);
          return;
        }
      } catch (e) {
        handler.reject(error);
      }
    } else {
      handler.next(error);
    }
  }

  void _registerInterceptor() {
    dioClient!.interceptors.add(
      QueuedInterceptorsWrapper(
        onError: _onErrorInterceptor,
        onRequest: (options, handler) => handler.next(options),
        onResponse: (response, handler) => handler.next(response),
      ),
    );
  }
}

class RefreshTokenInterceptorFailedEvent extends InterceptorEvent<void> {}
