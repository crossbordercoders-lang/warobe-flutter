// ignore_for_file: public_member_api_docs

import 'dart:convert';

mixin SerializableMixin {
  Map<String, dynamic> toJson();

  String serialize() {
    return jsonEncode(toJson());
  }
}
