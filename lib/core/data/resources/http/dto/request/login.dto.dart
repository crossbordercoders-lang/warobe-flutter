import 'package:json_annotation/json_annotation.dart';

part 'login.dto.g.dart';

///
/// [LoginDTO]
///
@JsonSerializable(createToJson: true, explicitToJson: true)
class LoginRequestDTO {
  ///
  static LoginRequestDTO fromJson(Map<String, dynamic> json) =>
      _$LoginRequestDTOFromJson(json);

  /// Connect the generated [_$LoginRequestDTOToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$LoginRequestDTOToJson(this);

  ///
  /// userId
  ///
  @JsonKey(name: 'login_id')
  final String userId;

  ///
  /// password
  ///
  @JsonKey(name: 'login_pwd')
  final String password;

  ///
  /// Constructor
  ///
  LoginRequestDTO(this.userId, this.password);
}
