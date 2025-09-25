import 'package:json_annotation/json_annotation.dart';

part 'recover.dto.g.dart';

///
/// [RecoverRequestDTO]
///
@JsonSerializable(createToJson: true, explicitToJson: true)
class RecoverRequestDTO {
  ///
  static RecoverRequestDTO fromJson(Map<String, dynamic> json) =>
      _$RecoverRequestDTOFromJson(json);

  /// Connect the generated [_$RecoverRequestDTOToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$RecoverRequestDTOToJson(this);

  ///
  /// userId
  ///
  @JsonKey(name: 'phone_number')
  final String phone;

  ///
  /// Constructor
  ///
  RecoverRequestDTO(this.phone);
}
