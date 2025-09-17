import 'package:json_annotation/json_annotation.dart';
import 'package:wardrobe_flutter/core/data/resources/converters/gender.converter.dart';
import 'package:wardrobe_flutter/core/data/resources/converters/string.to.int.converter.dart';
import 'package:wardrobe_flutter/core/data/resources/enums/gender.dart';

part 'user.model.g.dart';

///
/// [User]
///
@JsonSerializable(explicitToJson: true, createToJson: true)
class User {
  ///
  static User fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  /// Connect the generated [_$UserToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$UserToJson(this);

  @JsonKey(name: 'id')
  late int id;

  @JsonKey(name: 'first_name')
  String? firstName;

  @JsonKey(name: 'last_name')
  String? lastName;

  @JsonKey(name: 'email')
  String? email;

  @JsonKey(name: 'phone_number')
  String? phone;

  @JsonKey(name: 'country_code')
  String? countryCode;

  @JsonKey(name: 'username')
  String? userName;

  @GenderConverter()
  @JsonKey(name: 'gender')
  Gender? gender;

  @JsonKey(name: 'is_phone_verified')
  bool? isPhoneVerified;

  @JsonKey(name: 'birth_year')
  String? birthYear;

  @JsonKey(name: 'terms_agree')
  int? terms;

  @JsonKey(name: 'avatar')
  String? avatar;

  @StringOrIntToIntConverter()
  @JsonKey(name: 'credits')
  int? credits;

  @JsonKey(name: 'items_count')
  int? itemCount;

  @JsonKey(name: 'outfits_count')
  int? outfitsCount;
}
