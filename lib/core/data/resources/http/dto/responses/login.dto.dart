import 'package:json_annotation/json_annotation.dart';
import 'package:wardrobe_flutter/core/data/resources/converters/string.to.int.converter.dart';

part 'login.dto.g.dart';

///
/// [LoginDTO] Response
///
@JsonSerializable(createToJson: true, explicitToJson: true)
class LoginResponseDTO {
  ///
  static LoginResponseDTO fromJson(Map<String, dynamic> json) =>
      _$LoginResponseDTOFromJson(json);

  /// Connect the generated [_$LoginResponseDTOToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$LoginResponseDTOToJson(this);

  ///
  /// accessToken
  ///
  @JsonKey(name: 'access_token')
  String? accessToken;

  ///
  /// refreshToken
  ///
  @JsonKey(name: 'refresh_token')
  String? refreshToken;

  ///
  /// expiresIn
  ///
  @StringOrIntToIntConverter()
  @JsonKey(name: 'expires_in')
  int? expiresIn;

  ///
  /// Constructor
  ///
  LoginResponseDTO();
}
