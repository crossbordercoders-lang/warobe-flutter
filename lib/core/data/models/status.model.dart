import 'package:json_annotation/json_annotation.dart';

part 'status.model.g.dart';

///
/// [Status]
///
@JsonSerializable(createToJson: true, explicitToJson: true)
class Status {
  ///
  static Status fromJson(Map<String, dynamic> json) => _$StatusFromJson(json);

  /// Connect the generated [_$StatusToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$StatusToJson(this);

  @JsonKey(name: 'Status')
  final String? status;

  Status(this.status);
}
