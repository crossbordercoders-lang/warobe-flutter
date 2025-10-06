import 'package:json_annotation/json_annotation.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';
import 'package:wardrobe_flutter/core/data/models/image.item.dart';
import 'package:wardrobe_flutter/core/data/models/item.dart';

part 'wardrobe.item.g.dart';

///
/// [Wardrobe]
///
@JsonSerializable(createToJson: true, explicitToJson: true)
class Wardrobe {
  ///
  static Wardrobe fromJson(Map<String, dynamic> json) =>
      _$WardrobeFromJson(json);

  /// Connect the generated [_$WardrobeToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$WardrobeToJson(this);

  final int? id;

  final String? name;

  final Item? category;

  final Item? subcategory;

  final Item? occasion;

  final Item? season;

  final Item? pattern;

  final ImageItem? images;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  final List<Closet>? wardrobes;

  @JsonKey(name: 'used_in_outfit')
  final bool? usedInOutfit;

  Wardrobe(
    this.id,
    this.name,
    this.category,
    this.subcategory,
    this.occasion,
    this.season,
    this.pattern,
    this.images,
    this.createdAt,
    this.updatedAt,
    this.wardrobes,
    this.usedInOutfit,
  );
}

extension WardrobeOccasionsExt on List<Wardrobe> {
  List<Item> get distinctOccasions {
    final occasions = where(
      (w) => w.occasion != null,
    ).map((w) => w.occasion!).toSet(); // ensures uniqueness
    final list = occasions.toList();
    list.insert(0, Item(name: 'Any-Outfit', colorCode: '#CFD8DC', id: 0));
    return list;
  }
}
