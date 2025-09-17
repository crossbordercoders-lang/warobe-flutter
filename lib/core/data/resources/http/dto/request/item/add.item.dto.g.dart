// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add.item.dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddItemDTO _$AddItemDTOFromJson(Map<String, dynamic> json) => AddItemDTO(
  name: json['name'] as String,
  category: (json['category_id'] as num).toInt(),
  subcategoryId: (json['subcategory_id'] as num?)?.toInt(),
  pattern: (json['pattern_id'] as num?)?.toInt(),
  season: (json['season_id'] as num?)?.toInt(),
  occasion: (json['occasion_id'] as num?)?.toInt(),
  wardrobes: (json['wardrobes'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
);

Map<String, dynamic> _$AddItemDTOToJson(AddItemDTO instance) =>
    <String, dynamic>{
      'name': instance.name,
      'category_id': instance.category,
      'subcategory_id': instance.subcategoryId,
      'pattern_id': instance.pattern,
      'season_id': instance.season,
      'occasion_id': instance.occasion,
      'wardrobes': instance.wardrobes,
    };
