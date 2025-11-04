import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/dao.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/storage.interface.dart';
import 'package:wardrobe_flutter/core/data/models/setup.model.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/resources/storage/dao/user.dao.dart';

@singleton
class AuthDAO extends DAO {
  static const String _authKey = 'auth_key';

  static const String _setupKeys = 'setup_keys';

  static const String _accessTokenKey = 'access_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _expiresTimestampKey = 'expires_timestamp';
  static const String _customerEmpId = 'customer_vehicleId';
  static const String _tutorialVisited = 'tutorial_visited';

  ///
  /// [StorageInterface]
  ///
  final StorageInterface storage;

  ///
  /// [UserDAO]
  ///
  final UserDAO userDAO;

  ///
  /// Default cosntructor
  ///
  AuthDAO(this.storage, this.userDAO) : super('auth_');

  @override
  Future<bool> drop() async {
    final String? key = await storage.retrieveString(getKey(_authKey));
    await storage.delete(key);
    return await storage.delete(getKey(_accessTokenKey)) &&
        await storage.delete(getKey(_refreshTokenKey)) &&
        await storage.delete(getKey(_expiresTimestampKey)) &&
        await storage.delete(getKey(_authKey)) &&
        await storage.delete(getKey(_customerEmpId)) &&
        await storage.delete(getKey(_tutorialVisited)) &&
        await storage.delete(getKey(_setupKeys));
  }

  ///
  /// Get Access Token
  ///
  Future<String?> getAccessToken() async {
    return storage.retrieveString(getKey(_accessTokenKey));
  }

  ///
  /// Get user code client
  ///
  Future<String?> getCustomerVehicleId() {
    return storage.retrieveString(getKey(_customerEmpId));
  }

  ///
  /// Get expires timestamp in milliseconds
  ///
  Future<int?> getExpiresTimestamp() {
    return storage.retrieveInt(getKey(_expiresTimestampKey));
  }

  ///
  /// Get Refresh Token
  ///
  Future<String?> getRefreshToken() async =>
      storage.retrieveString(getKey(_refreshTokenKey));

  ///
  /// Get [User]
  ///
  Future<User?> getUser() async {
    final String? key = await storage.retrieveString(getKey(_authKey));
    return key == null ? null : await userDAO.getDirectUser(key);
  }

  ///
  /// Check if the api tokens were saved
  ///
  Future<bool> hasApiTokens() async {
    return await storage.exists(getKey(_accessTokenKey)) &&
        await storage.exists(getKey(_refreshTokenKey));
  }

  ///
  /// Save Api Tokens
  ///
  Future<void> saveApiTokens(
    String? accessToken,
    String? refreshToken,
    int? expiresTimestamp,
  ) async {
    await storage.save(getKey(_accessTokenKey), accessToken);
    await storage.save(getKey(_refreshTokenKey), refreshToken);
    await storage.save(getKey(_expiresTimestampKey), expiresTimestamp);
  }

  ///
  /// Check if the code client were saved
  ///
  Future<bool> hasCustomerEmpId() async {
    return await storage.exists(getKey(_customerEmpId));
  }

  ///
  /// Save code client
  ///
  Future<void> saveCustomerEmpId(String? customerEmail) async {
    await storage.save(getKey(_customerEmpId), customerEmail);
  }

  ///
  /// Save [User]
  ///
  Future<void> saveUser(User user) async {
    final String? key = await userDAO.saveUser(user);
    await storage.save(getKey(_authKey), key);
  }

  ///
  /// Save [Setup]
  ///
  Future<void> saveSetup(Setup setup) async {
    final String json = jsonEncode(setup.toJson());
    await storage.save(getKey(_setupKeys), json);
  }

  ///
  /// Get saved Setup by key
  ///
  Future<Setup?> getSetup() async {
    final String? data = await storage.retrieveString(getKey(_setupKeys));
    return data != null ? Setup.fromJson(jsonDecode(data)) : null;
  }
}
