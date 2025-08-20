import 'package:json_annotation/json_annotation.dart';

part 'exp.dto.g.dart';

///
/// [ExpDTO]
///
@JsonSerializable(createToJson: true, explicitToJson: true)
class ExpRequestDTO {
  ///
  static ExpRequestDTO fromJson(Map<String, dynamic> json) =>
      _$ExpRequestDTOFromJson(json);

  /// Connect the generated [_$ExpRequestDTOToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$ExpRequestDTOToJson(this);

  ///
  /// empId
  ///
  @JsonKey(name: 'emp_id')
  final String empId;

  ///
  /// type Note : Valid Types areS,P,ANP
  ///
  @JsonKey(name: 'request_type')
  final String type;

  ///
  /// Constructor
  ///
  ExpRequestDTO(this.empId, this.type);
}
