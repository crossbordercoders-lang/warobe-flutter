// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outfit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Outfit _$OutfitFromJson(Map<String, dynamic> json) => Outfit(
  (json['id'] as num?)?.toInt(),
  json['name'] as String?,
  json['occasion'] == null
      ? null
      : Item.fromJson(json['occasion'] as Map<String, dynamic>),
  json['season'] == null
      ? null
      : Item.fromJson(json['season'] as Map<String, dynamic>),
  json['style'] == null
      ? null
      : Item.fromJson(json['style'] as Map<String, dynamic>),
  json['ai'] == null
      ? null
      : ImageItem.fromJson(json['ai'] as Map<String, dynamic>),
  json['created_at'] as String?,
  json['updated_at'] as String?,
);

Map<String, dynamic> _$OutfitToJson(Outfit instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'occasion': instance.occasion?.toJson(),
  'season': instance.season?.toJson(),
  'style': instance.style?.toJson(),
  'ai': instance.ai?.toJson(),
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
};
