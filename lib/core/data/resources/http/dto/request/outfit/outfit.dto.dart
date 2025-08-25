import 'package:json_annotation/json_annotation.dart';

part 'outfit.dto.g.dart';

///
/// [OutfitDTO]
///
@JsonSerializable(createToJson: true, explicitToJson: true)
class OutfitDTO {
  ///
  static OutfitDTO fromJson(Map<String, dynamic> json) =>
      _$OutfitDTOFromJson(json);

  /// Connect the generated [_$OutfitDTOToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$OutfitDTOToJson(this);

  ///
  /// name
  ///
  final String name;

  ///
  /// items
  ///
  final List<int> items;

  ///
  /// style
  ///
  @JsonKey(name: 'style_id')
  final int? style;

  ///
  /// season
  ///
  @JsonKey(name: 'season_id')
  final int? season;

  ///
  /// occasion
  ///
  @JsonKey(name: 'occasion_id')
  final int? occasion;

  ///
  /// Constructor
  ///
  OutfitDTO({
    required this.name,
    required this.items,
    this.style,
    this.season,
    this.occasion,
  });
}
