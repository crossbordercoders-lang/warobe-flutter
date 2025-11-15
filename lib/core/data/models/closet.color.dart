import 'package:json_annotation/json_annotation.dart';

part 'closet.color.g.dart';

///
/// [ClosetColor]
///
@JsonSerializable(createToJson: true, explicitToJson: true)
class ClosetColor {
  ///
  static ClosetColor fromJson(Map<String, dynamic> json) => _$ClosetColorFromJson(json);

  /// Connect the generated [_$ClosetColorToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$ClosetColorToJson(this);

  @JsonKey(name: 'id')
  final int? id;

  @JsonKey(name: 'code')
  final String? code;

  ClosetColor(
    this.id,
    this.code,
  );
}
