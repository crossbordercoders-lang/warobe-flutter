import 'package:intl/intl.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';
import 'package:wardrobe_flutter/core/data/models/image.item.dart';
import 'package:wardrobe_flutter/core/data/models/item.dart';
import 'package:wardrobe_flutter/core/data/models/wardrobe.item.dart';

part 'outfit.g.dart';

///
/// [Outfit]
///
@JsonSerializable(createToJson: true, explicitToJson: true)
class Outfit {
  ///
  static Outfit fromJson(Map<String, dynamic> json) => _$OutfitFromJson(json);

  /// Connect the generated [_$OutfitToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$OutfitToJson(this);

  final int? id;

  final String? name;

  ImageItem? ai;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  @JsonKey(name: 'is_liked')
  final bool? isLiked;

  @JsonKey(name: 'review')
  final String? review;

  @JsonKey(name: 'occasions')
  final List<Item>? occasions;

  @JsonKey(name: 'seasons')
  final List<Item>? seasons;

  @JsonKey(name: 'wardrobes')
  final List<Closet>? wardrobes;

  @JsonKey(name: 'wardrobe_items')
  final List<Wardrobe>? wardrobeItems;

  Outfit(
    this.id,
    this.name,
    this.ai,
    this.createdAt,
    this.updatedAt,
    this.isLiked,
    this.review,
    this.occasions,
    this.seasons,
    this.wardrobes,
    this.wardrobeItems,
  );

  String? getCreatedDate() {
    final displayFormat = DateFormat('MMM dd yyyy');
    DateTime dateTime = DateTime.parse(createdAt!);
    return displayFormat.format(dateTime);
  }
}
