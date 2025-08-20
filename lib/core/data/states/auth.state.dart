import 'package:flutter/widgets.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';

/// [AuthState]
///
/// Global app state that represent authentication state
///
class AuthState extends ChangeNotifier {
  User? _user;
  String? _accessToken;
  String? _refreshToken;
  String? _userId;

  /// Access token for authenticated request
  String? get accessToken => _accessToken;

  /// Refresh token to refesh access token
  String? get refreshToken => _refreshToken;

  /// Refresh token to refesh access token
  String? get customerId => _userId;

  /// [User]
  /// Authenticated user
  User? get user => _user;

  /// clear the state
  void clear({
    bool clearUser = false,
    bool clearAccessToken = false,
    bool clearRefreshToken = false,
    bool clearCodeClient = false,
  }) {
    if (clearUser) _user = null;
    if (clearAccessToken) _accessToken = null;
    if (clearRefreshToken) _refreshToken = null;
    if (clearCodeClient) _userId = null;

    notifyListeners();
  }

  /// clear the state
  void clearAll() {
    clear(
      clearAccessToken: true,
      clearRefreshToken: true,
      clearUser: true,
      clearCodeClient: true,
    );
  }

  /// fill the state
  void fill({
    User? user,
    String? accessToken,
    String? refreshToken,
    String? customerId,
  }) {
    if (user != null) {
      _user = user;
    }
    if (accessToken != null) {
      _accessToken = accessToken;
    }
    if (refreshToken != null) {
      _refreshToken = refreshToken;
    }
    if (customerId != null) {
      _userId = customerId;
    }

    notifyListeners();
  }

  /// Set the access token
  void setAccessToken(String accessToken) {
    _accessToken = accessToken;
    notifyListeners();
  }

  /// Set the access token
  void setRefreshToken(String refreshToken) {
    _refreshToken = refreshToken;
    notifyListeners();
  }

  /// Set the user
  void setUser(User user) {
    _user = user;
    notifyListeners();
  }

  /// Set the customerId
  void setCustomerId(String? customerId) {
    _userId = customerId;
    notifyListeners();
  }
}
