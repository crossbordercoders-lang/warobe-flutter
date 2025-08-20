import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:injectable/injectable.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/core/data/states/connectivity.state.dart';

///
/// [ConnectivityService]
///
@singleton
class ConnectivityService {
  /// [ConnectivityState]
  late ConnectivityState connectivityState;

  /// subcription to connectivity changes
  StreamSubscription<List<ConnectivityResult>>? _subscription;

  ///
  /// Constructor
  ///
  ConnectivityService() {
    connectivityState = ConnectivityState();
  }

  ///
  /// Get injected [ConnectivityService]
  ///
  factory ConnectivityService.injected() => injector<ConnectivityService>();

  /// if the user has connectivity
  bool get connected => connectivityState.isConnected;

  /// initialize
  Future<void> initialize() async {
    try {
      connectivityState.setConnectivityResult(
        await (Connectivity().checkConnectivity()),
      );
      _subscription ??= Connectivity().onConnectivityChanged.listen((
        connectivityResult,
      ) {
        connectivityState.setConnectivityResult(connectivityResult);
      });
    } catch (e) {
      //
    }
  }

  /// dispose
  @disposeMethod
  void dispose() {
    _subscription?.cancel();
  }
}
