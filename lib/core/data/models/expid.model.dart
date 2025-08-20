import 'package:json_annotation/json_annotation.dart';

part 'expid.model.g.dart';

///
/// [ExpId]
///
@JsonSerializable(createToJson: true, explicitToJson: true)
class ExpId {
  ///
  static ExpId fromJson(Map<String, dynamic> json) => _$ExpIdFromJson(json);

  /// Connect the generated [_$ExpIdToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$ExpIdToJson(this);

  @JsonKey(name: 'exp_id')
  final String? expId;

  ExpId(this.expId);
}
