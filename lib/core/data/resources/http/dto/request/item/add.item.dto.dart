import 'package:json_annotation/json_annotation.dart';

part 'add.item.dto.g.dart';

///
/// [AddItemDTO]
///
@JsonSerializable(createToJson: true, explicitToJson: true)
class AddItemDTO {
  ///
  static AddItemDTO fromJson(Map<String, dynamic> json) =>
      _$AddItemDTOFromJson(json);

  /// Connect the generated [_$AddItemDTOToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$AddItemDTOToJson(this);

  ///
  /// name
  ///
  final String name;

  ///
  /// category
  ///
  @JsonKey(name: 'category_id')
  final int category;

  ///
  /// category
  ///
  @JsonKey(name: 'subcategory_id')
  final int? subcategoryId;

  ///
  /// pattern
  ///
  @JsonKey(name: 'pattern_id')
  final int? pattern;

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
  final List<int>? wardrobes;

  ///
  /// Constructor
  ///
  AddItemDTO({
    required this.name,
    required this.category,
    this.subcategoryId,
    this.pattern,
    this.season,
    this.occasion,
    this.wardrobes,
  });
}
