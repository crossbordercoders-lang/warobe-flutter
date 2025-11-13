import 'package:json_annotation/json_annotation.dart';

part 'edit_wardrobe.dto.g.dart';

///
/// [EditWardrobeDTO]
///
@JsonSerializable(createToJson: true, explicitToJson: true)
class EditWardrobeDTO {
  ///
  static EditWardrobeDTO fromJson(Map<String, dynamic> json) =>
      _$EditWardrobeDTOFromJson(json);

  /// Connect the generated [_$EditWardrobeDTOToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$EditWardrobeDTOToJson(this);

  ///
  /// Wardrobe name
  ///
  final String? name;

  ///
  /// Wardrobe name
  ///
  @JsonKey(name: 'color_id')
  final int? colorId;

  ///
  /// Outfit IDs
  ///
  final List<int>? outfits;

  ///
  /// Item IDs
  ///
  final List<int>? items;

  ///
  /// Constructor
  ///
  EditWardrobeDTO({this.name, this.outfits, this.items, this.colorId});
}
