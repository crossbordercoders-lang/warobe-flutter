import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:wardrobe_flutter/core/basics/mixins/serializable.mixin.dart';

/// [AppSerialization]
class AppSerialization {
  static final AppSerialization _instance = AppSerialization._();

  AppSerialization._();

  /// factory
  factory AppSerialization() => _instance;

  /// Serialize annotated object
  String serialize<T>(Object data) {
    return data is SerializableMixin ? data.serialize() : jsonEncode(data);
  }

  /// Serialize annotated object to JSON [Map]
  Map<String, dynamic>? toMap<T>(Object data) {
    if (data is SerializableMixin) {
      return data.toJson();
    }
    throw ArgumentError.value(data, 'data', 'Expected a SerializableMixin');
  }

  /// Deserialize [data] to an annotated object of type [T]
  T? deserialize<T>(
    dynamic data,
    T Function(Map<String, dynamic> json) fromJson,
  ) {
    return data is String
        ? fromJson(jsonDecode(data) as Map<String, dynamic>)
        : data is Map
        ? fromJson(data as Map<String, dynamic>)
        : null;
  }

  /// Deserialize [data] to an annotated object of type [T]
  ///
  /// This should be prioritize for heavy data like List of objects
  Future<T?> deserializeInCompute<T>(
    dynamic data,
    T Function(Map<String, dynamic> json) fromJson,
  ) {
    return compute((Object? m) {
      return AppSerialization().deserialize<T>(data, fromJson);
    }, null);
  }
}
