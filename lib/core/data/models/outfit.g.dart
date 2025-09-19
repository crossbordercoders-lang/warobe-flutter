// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outfit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Outfit _$OutfitFromJson(Map<String, dynamic> json) => Outfit(
  (json['id'] as num?)?.toInt(),
  json['name'] as String?,
  json['ai'] == null
      ? null
      : ImageItem.fromJson(json['ai'] as Map<String, dynamic>),
  json['created_at'] as String?,
  json['updated_at'] as String?,
  json['is_liked'] as bool?,
  json['review'] as String?,
  (json['occasions'] as List<dynamic>?)
      ?.map((e) => Item.fromJson(e as Map<String, dynamic>))
      .toList(),
  (json['seasons'] as List<dynamic>?)
      ?.map((e) => Item.fromJson(e as Map<String, dynamic>))
      .toList(),
  (json['wardrobes'] as List<dynamic>?)
      ?.map((e) => Closet.fromJson(e as Map<String, dynamic>))
      .toList(),
  (json['wardrobe_items'] as List<dynamic>?)
      ?.map((e) => Wardrobe.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$OutfitToJson(Outfit instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'ai': instance.ai?.toJson(),
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
  'is_liked': instance.isLiked,
  'review': instance.review,
  'occasions': instance.occasions?.map((e) => e.toJson()).toList(),
  'seasons': instance.seasons?.map((e) => e.toJson()).toList(),
  'wardrobes': instance.wardrobes?.map((e) => e.toJson()).toList(),
  'wardrobe_items': instance.wardrobeItems?.map((e) => e.toJson()).toList(),
};
