import 'package:intl/intl.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:wardrobe_flutter/core/data/models/image.item.dart';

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

  final ImageItem? ai;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  @JsonKey(name: 'is_liked')
  final bool? isLiked;

  @JsonKey(name: 'review')
  final String? review;

  Outfit(
    this.id,
    this.name,
    this.ai,
    this.createdAt,
    this.updatedAt,
    this.isLiked,
    this.review,
  );

  String? getCreatedDate() {
    final displayFormat = DateFormat('MMM dd yyyy');
    DateTime dateTime = DateTime.parse(createdAt!);
    return displayFormat.format(dateTime);
  }
}
