import 'package:json_annotation/json_annotation.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';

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

  final List<User>? value;

  ///
  /// Constructor
  ///
  LoginResponseDTO(this.value);
}
