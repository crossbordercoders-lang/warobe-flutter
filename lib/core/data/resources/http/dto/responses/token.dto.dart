import 'package:json_annotation/json_annotation.dart';

part 'token.dto.g.dart';

///
/// [LoginDTO] Response
///
@JsonSerializable(createToJson: true, explicitToJson: true)
class TokenResponseDTO {
  ///
  static TokenResponseDTO fromJson(Map<String, dynamic> json) =>
      _$TokenResponseDTOFromJson(json);

  /// Connect the generated [_$TokenResponseDTOToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$TokenResponseDTOToJson(this);

  @JsonKey(name: 'token_type')
  final String? tokenType;
  @JsonKey(name: 'expires_in')
  final int? expiresIn;
  @JsonKey(name: 'ext_expires_in')
  final int? extExpiresIn;
  @JsonKey(name: 'access_token')
  final String? accessToken;

  ///
  /// Constructor
  ///
  TokenResponseDTO(this.tokenType, this.expiresIn, this.extExpiresIn, this.accessToken);
}
