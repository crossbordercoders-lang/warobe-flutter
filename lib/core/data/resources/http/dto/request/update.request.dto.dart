import 'package:json_annotation/json_annotation.dart';

part 'update.request.dto.g.dart';

@JsonSerializable(createToJson: true, explicitToJson: true)
class UpdateRequestDTO {
  static UpdateRequestDTO fromJson(Map<String, dynamic> json) =>
      _$UpdateRequestDTOFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateRequestDTOToJson(this);

  @JsonKey(name: 'username')
  final String? username;

  @JsonKey(name: 'first_name')
  final String? firstName;

  @JsonKey(name: 'last_name')
  final String? lastName;

  @JsonKey(name: 'gender')
  final int? gender;

  @JsonKey(name: 'email')
  final String? email;

  @JsonKey(name: 'country_code')
  final String? countryCode;

  @JsonKey(name: 'phone_number')
  final String? phoneNumber;

  @JsonKey(name: 'password')
  final String? password;

  @JsonKey(name: 'birth_year')
  final String? birthYear;

  @JsonKey(name: 'terms_agree')
  final bool? termsAgree;

  UpdateRequestDTO({
    this.username,
    this.firstName,
    this.lastName,
    this.gender,
    this.email,
    this.countryCode,
    this.phoneNumber,
    this.password,
    this.birthYear,
    this.termsAgree,
  });
}
