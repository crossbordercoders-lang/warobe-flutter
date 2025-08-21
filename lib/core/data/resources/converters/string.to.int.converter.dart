import 'package:json_annotation/json_annotation.dart';

class StringOrIntToIntConverter implements JsonConverter<int, Object?> {
  const StringOrIntToIntConverter();

  @override
  int fromJson(Object? json) {
    if (json == null) return 0;
    if (json is int) return json;
    if (json is String) return int.tryParse(json) ?? 0;
    return 0;
  }

  @override
  Object toJson(int object) => object;
}
