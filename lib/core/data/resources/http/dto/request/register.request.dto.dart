import 'package:json_annotation/json_annotation.dart';

part 'register.request.dto.g.dart';

@JsonSerializable(createToJson: true, explicitToJson: true)
class RegisterRequestDTO {
  static RegisterRequestDTO fromJson(Map<String, dynamic> json) =>
      _$RegisterRequestDTOFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterRequestDTOToJson(this);

  @JsonKey(name: 'username')
  final String username;

  @JsonKey(name: 'first_name')
  final String firstName;

  @JsonKey(name: 'last_name')
  final String lastName;

  @JsonKey(name: 'gender')
  final int gender;

  @JsonKey(name: 'email')
  final String email;

  @JsonKey(name: 'country_code')
  final String countryCode;

  @JsonKey(name: 'phone_number')
  final String phoneNumber;

  @JsonKey(name: 'password')
  final String password;

  @JsonKey(name: 'birth_year')
  final String birthYear;

  @JsonKey(name: 'terms_agree')
  final bool termsAgree;

  RegisterRequestDTO({
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.email,
    required this.countryCode,
    required this.phoneNumber,
    required this.password,
    required this.birthYear,
    required this.termsAgree,
  });
}
