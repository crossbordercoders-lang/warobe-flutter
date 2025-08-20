import 'package:json_annotation/json_annotation.dart';

part 'setup.dto.g.dart';

///
/// [SetupDTO]
///
@JsonSerializable(createToJson: true, explicitToJson: true)
class SetupDTO {
  ///
  static SetupDTO fromJson(Map<String, dynamic> json) =>
      _$SetupDTOFromJson(json);

  /// Connect the generated [_$SetupDTOToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$SetupDTOToJson(this);

  String? key1;
  String? key2;
  String? key3;

  SetupDTO();
}
