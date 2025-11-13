import 'package:json_annotation/json_annotation.dart';
import 'package:wardrobe_flutter/core/data/models/closet.image.dart';
import 'package:wardrobe_flutter/core/data/models/image.item.dart';
import 'package:wardrobe_flutter/core/data/models/outfit.dart';
import 'package:wardrobe_flutter/core/data/models/wardrobe.item.dart';

part 'closets.g.dart';

///
/// [Closet]
///
@JsonSerializable(createToJson: true, explicitToJson: true)
class Closet {
  ///
  static Closet fromJson(Map<String, dynamic> json) => _$ClosetFromJson(json);

  /// Connect the generated [_$ClosetToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$ClosetToJson(this);

  @JsonKey(name: 'id')
  final int? id;

  @JsonKey(name: 'name')
  final String? name;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  @JsonKey(name: 'items')
  final List<Wardrobe>? items;

  @JsonKey(name: 'outfits')
  final List<Outfit>? outfits;

  @JsonKey(name: 'outfit_count')
  final int? outfitCount;

  @JsonKey(name: 'item_count')
  final int? itemCount;

  @JsonKey(name: 'default_image')
  final String? defaultImage;

  @JsonKey(name: 'images')
  final ImageItem? image;

  @JsonKey(includeFromJson: false, includeToJson: false)
  List<ClosetImage>? closetImages;

  @JsonKey(name: 'color_code')
  final String? colorCode;

  Closet(
    this.id,
    this.name,
    this.createdAt,
    this.updatedAt,
    this.items,
    this.outfits,
    this.itemCount,
    this.outfitCount,
    this.defaultImage,
    this.image,
    this.colorCode
  );
}
