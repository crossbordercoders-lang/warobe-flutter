import 'package:json_annotation/json_annotation.dart';
import 'package:wardrobe_flutter/core/data/resources/enums/gender.dart';

class GenderConverter implements JsonConverter<Gender, int?> {
  const GenderConverter();

  @override
  Gender fromJson(int? json) {
    switch (json) {
      case 1:
        return Gender.male;
      case 2:
        return Gender.female;
      default:
        return Gender.other;
    }
  }

  @override
  int? toJson(Gender object) {
    switch (object) {
      case Gender.male:
        return 1;
      case Gender.female:
        return 2;
      case Gender.other:
        return null; // or 0 if your API expects it
    }
  }
}
