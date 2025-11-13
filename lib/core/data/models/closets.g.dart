// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'closets.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Closet _$ClosetFromJson(Map<String, dynamic> json) => Closet(
  (json['id'] as num?)?.toInt(),
  json['name'] as String?,
  json['created_at'] as String?,
  json['updated_at'] as String?,
  (json['items'] as List<dynamic>?)
      ?.map((e) => Wardrobe.fromJson(e as Map<String, dynamic>))
      .toList(),
  (json['outfits'] as List<dynamic>?)
      ?.map((e) => Outfit.fromJson(e as Map<String, dynamic>))
      .toList(),
  (json['item_count'] as num?)?.toInt(),
  (json['outfit_count'] as num?)?.toInt(),
  json['default_image'] as String?,
  json['images'] == null
      ? null
      : ImageItem.fromJson(json['images'] as Map<String, dynamic>),
  json['color_code'] as String?,
);

Map<String, dynamic> _$ClosetToJson(Closet instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
  'items': instance.items?.map((e) => e.toJson()).toList(),
  'outfits': instance.outfits?.map((e) => e.toJson()).toList(),
  'outfit_count': instance.outfitCount,
  'item_count': instance.itemCount,
  'default_image': instance.defaultImage,
  'images': instance.image?.toJson(),
  'color_code': instance.colorCode,
};
