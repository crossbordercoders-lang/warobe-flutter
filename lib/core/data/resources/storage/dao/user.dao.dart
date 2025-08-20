import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/dao.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/storage.interface.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/services/helpers/utils.helper.dart';

///
/// [UserDAO]
///
@singleton
class UserDAO extends DAO {
  ///
  /// [StorageInterface]
  ///
  final StorageInterface storage;

  ///
  /// Constructor
  ///
  UserDAO(this.storage) : super('users_');

  ///
  /// Save [user] info
  ///
  Future<String?> saveUser(User user) async {
    final String json = jsonEncode(user.toJson());
    final String key = getKeyFromUser(user);
    await storage.save(key, json);

    return key;
  }

  ///
  /// Get saved user by hashId
  ///
  Future<User?> getUserByHashId(String hashId) {
    return getUser(hashId);
  }

  ///
  /// Get saved user by email
  ///
  Future<User?> getUserByUId(String uId) {
    return getUser(UtilsHelper.hashString(uId));
  }

  ///
  /// Get saved user by [email] or [hashId]
  ///
  Future<User?> getUserBy(String customerUId, String hashId) async {
    return await getUserByUId(customerUId) ?? await getUserByHashId(hashId);
  }

  ///
  /// Get saved user by key
  ///
  Future<User?> getUser(String key) async {
    final String? data = await storage.retrieveString(getKey(key));
    return data != null ? User.fromJson(jsonDecode(data)) : null;
  }

  ///
  /// Get saved user by specific key
  ///
  Future<User?> getDirectUser(String key) async {
    final String? data = await storage.retrieveString(key);
    return data != null ? User.fromJson(jsonDecode(data)) : null;
  }

  ///
  /// Get key for data saved or to save
  ///
  String getKeyFromUser(User user) {
    return getKey(UtilsHelper.hashString(user.empId.toString()));
  }

  @override
  Future<bool> drop() {
    return storage.delete('users_');
  }
}
