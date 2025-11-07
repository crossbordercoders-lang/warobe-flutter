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
/// Handles token refresh logic for simultaneous requests
/// Uses a shared Completer to ensure only one refresh happens at a time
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

  /// 👇 Single shared refresh operation (used by all pending requests)
  /// This ensures multiple simultaneous 401 errors trigger only ONE refresh
  static Completer<bool>? _refreshCompleter;

  ///
  /// Constructor
  ///
  RefreshTokenInterceptor(this.authDAO, this.dioClient) {
    _registerInterceptor();
  }

  /// Emits logout event when refresh fails
  void _emitLogOutEvent() {
    if (onEmit != null) onEmit!(RefreshTokenInterceptorFailedEvent());
  }

  /// Handles the token refresh logic safely
  /// If a refresh is already in progress, waits for it instead of starting a new one
  Future<bool> _handleRefreshToken() async {
    // 🔒 If a refresh is already in progress, wait for it
    if (_refreshCompleter != null && !_refreshCompleter!.isCompleted) {
      return _refreshCompleter!.future;
    }

    // 🆕 Create a new completer for this refresh operation
    final completer = Completer<bool>();
    _refreshCompleter = completer;

    try {
      final AuthenticationService authenticationService =
          injector<AuthenticationService>();
      final String? refreshToken = await authenticationService.authDAO
          .getRefreshToken();

      // ❌ No refresh token available
      if (refreshToken == null) {
        _emitLogOutEvent();
        completer.complete(false);
        _refreshCompleter = null;
        return false;
      }

      // ❌ Too many refresh attempts
      if (_refreshTried >= 3) {
        _refreshTried = 0;
        _emitLogOutEvent();
        completer.complete(false);
        _refreshCompleter = null;
        return false;
      }

      _refreshTried++;

      // 🔄 Attempt to refresh the token
      final bool succeed = await authenticationService.refreshToken();

      // ✅ Reset counter on success
      if (succeed) {
        _refreshTried = 0;
      } else {
        _emitLogOutEvent();
      }

      completer.complete(succeed);
      _refreshCompleter = null;

      return succeed;
    } on DioException catch (_) {
      // ❌ Refresh failed with DioException
      completer.complete(false);
      _refreshCompleter = null;
      _emitLogOutEvent();
      return false;
    } catch (e) {
      // ❌ Unexpected error during refresh
      completer.complete(false);
      _refreshCompleter = null;
      _emitLogOutEvent();
      return false;
    }
  }

  /// Error interceptor that handles 401 responses
  Future<void> _onErrorInterceptor(
    DioException error,
    ErrorInterceptorHandler handler,
  ) async {
    final extraData = error.requestOptions.extra;

    // Skip refresh if the request explicitly doesn't need it
    if (extraData.isNotEmpty &&
        extraData.containsKey(DioClient.extraDataRefreskTokenNotNeedKey) &&
        extraData[DioClient.extraDataRefreskTokenNotNeedKey] == true) {
      handler.next(error);
      return;
    }

    // Handle 401 Unauthorized errors for authenticated requests
    if (error.response?.statusCode == 401 &&
        error.requestOptions.baseUrl == Application().parameters.serverUrl) {
      try {
        // 🔄 Trigger refresh (or wait if already refreshing)
        final bool succeed = await _handleRefreshToken();

        if (succeed) {
          // ✅ Retry the original request with new token
          final response = await dioClient!.authenticatedRequestWithOptions(
            error.response!.requestOptions,
          );
          handler.resolve(response);
          return;
        } else {
          // ❌ Refresh failed, reject the request
          handler.reject(error);
          return;
        }
      } catch (e) {
        // ❌ Error during retry, reject the request
        handler.reject(error);
        return;
      }
    } else {
      // Not a 401 or not our server, pass through
      handler.next(error);
    }
  }

  /// Registers the interceptor with QueuedInterceptorsWrapper
  /// This ensures requests are processed sequentially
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

///
/// Event emitted when refresh token operation fails
/// This signals that the user should be logged out
///
class RefreshTokenInterceptorFailedEvent extends InterceptorEvent<void> {}
