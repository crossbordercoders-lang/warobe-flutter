import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';

///
/// [ConnectivityState]
///
class ConnectivityState extends ChangeNotifier {
  List<ConnectivityResult>? _connectivityResult;

  /// Get the current connectivity status
  List<ConnectivityResult>? get connectivityResult => _connectivityResult;

  void setConnectivityResult(List<ConnectivityResult> results) {
    _connectivityResult = results;
    notifyListeners();
  }

  /// Check if it's connected
  bool get isConnected =>
      _connectivityResult != null &&
      _connectivityResult?.contains(ConnectivityResult.none) == false;
}
