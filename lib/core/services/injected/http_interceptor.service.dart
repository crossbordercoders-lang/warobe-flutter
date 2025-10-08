import 'dart:async';

import 'package:flutter/rendering.dart';
import 'package:injectable/injectable.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/app/kernel/routing/app.router.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dio/interceptors/interceptor_manager.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dio/interceptors/refresh_token.interceptor.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';

///
/// [HttpInterceptorService]
///
@singleton
class HttpInterceptorService {
  final InterceptorManager interceptorManager;

  StreamSubscription<InterceptorEvent<dynamic>>? _subscription;
  bool _listening = false;
  bool _isHandlingLogout = false;

  HttpInterceptorService(this.interceptorManager);

  factory HttpInterceptorService.injected() =>
      injector<HttpInterceptorService>();

  ///
  /// Start listening for interceptor events
  ///
  void startListening() {
    if (_listening) return;
    _listening = true;

    interceptorManager.canEmit();
    _subscription = interceptorManager.stream.listen((event) {
      if (event is RefreshTokenInterceptorFailedEvent) {
        _handleRefreshTokenFailedEvent();
      }
    });
  }

  ///
  /// Stop listening (e.g. during logout)
  ///
  void stopListening() {
    _subscription?.cancel();
    _subscription = null;
    _listening = false;
  }

  ///
  /// Handles token refresh failure → logout flow
  ///
  void _handleRefreshTokenFailedEvent() {
    // Avoid multiple logout triggers in short time
    if (_isHandlingLogout) return;
    _isHandlingLogout = true;

    Future<dynamic>.delayed(const Duration(seconds: 4), () async {
      final authService = AuthenticationService.injected();

      if (authService.authenticated) {
        try {
          // 👇 Stop listening during logout
          stopListening();

          await authService.logoutWithoutConfirmation(
            injector<AppRouter>().navigatorKey.currentContext!,
            needLogout: false,
          );

          // 👇 Restart listening after logout
          startListening();
        } catch (e) {
          debugPrint('Logout error: $e');
        }
      }

      // Reset the flag to allow future logout triggers if needed
      _isHandlingLogout = false;
    });
  }
}
