import 'package:json_annotation/json_annotation.dart';

part 'add_to_wardrobe.dto.g.dart';

///
/// [AddToWardrobeDTO]
///
@JsonSerializable(createToJson: true, explicitToJson: true)
class AddToWardrobeDTO {
  ///
  static AddToWardrobeDTO fromJson(Map<String, dynamic> json) =>
      _$AddToWardrobeDTOFromJson(json);

  /// Connect the generated [_$AddToWardrobeDTOToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$AddToWardrobeDTOToJson(this);

  ///
  /// wardrobes
  ///
  final List<int>? wardrobes;

  ///
  /// wardrobes
  ///
  final List<int>? seasons;

  ///
  /// wardrobes
  ///
  final List<int>? occasions;

  ///
  /// wardrobes
  ///
  @JsonKey(name: 'is_liked')
  final bool? isLiked;

  ///
  /// wardrobes
  ///
  final String? review;

  ///
  /// Constructor
  ///
  AddToWardrobeDTO({
    this.seasons,
    this.occasions,
    this.isLiked,
    this.review,
    this.wardrobes,
  });
}
