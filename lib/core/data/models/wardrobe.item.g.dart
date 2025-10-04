// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wardrobe.item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Wardrobe _$WardrobeFromJson(Map<String, dynamic> json) => Wardrobe(
  (json['id'] as num?)?.toInt(),
  json['name'] as String?,
  json['category'] == null
      ? null
      : Item.fromJson(json['category'] as Map<String, dynamic>),
  json['subcategory'] == null
      ? null
      : Item.fromJson(json['subcategory'] as Map<String, dynamic>),
  json['occasion'] == null
      ? null
      : Item.fromJson(json['occasion'] as Map<String, dynamic>),
  json['season'] == null
      ? null
      : Item.fromJson(json['season'] as Map<String, dynamic>),
  json['pattern'] == null
      ? null
      : Item.fromJson(json['pattern'] as Map<String, dynamic>),
  json['images'] == null
      ? null
      : ImageItem.fromJson(json['images'] as Map<String, dynamic>),
  json['created_at'] as String?,
  json['updated_at'] as String?,
  (json['wardrobes'] as List<dynamic>?)
      ?.map((e) => Closet.fromJson(e as Map<String, dynamic>))
      .toList(),
  json['used_in_outfit'] as bool?,
);

Map<String, dynamic> _$WardrobeToJson(Wardrobe instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'category': instance.category?.toJson(),
  'subcategory': instance.subcategory?.toJson(),
  'occasion': instance.occasion?.toJson(),
  'season': instance.season?.toJson(),
  'pattern': instance.pattern?.toJson(),
  'images': instance.images?.toJson(),
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
  'wardrobes': instance.wardrobes?.map((e) => e.toJson()).toList(),
  'used_in_outfit': instance.usedInOutfit,
};
