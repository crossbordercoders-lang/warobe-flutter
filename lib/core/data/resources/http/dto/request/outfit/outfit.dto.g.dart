// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outfit.dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OutfitDTO _$OutfitDTOFromJson(Map<String, dynamic> json) => OutfitDTO(
  name: json['name'] as String,
  items: (json['items'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
  style: (json['style_id'] as num?)?.toInt(),
  season: (json['season_id'] as num?)?.toInt(),
  occasion: (json['occasion_id'] as num?)?.toInt(),
);

Map<String, dynamic> _$OutfitDTOToJson(OutfitDTO instance) => <String, dynamic>{
  'name': instance.name,
  'items': instance.items,
  'style_id': instance.style,
  'season_id': instance.season,
  'occasion_id': instance.occasion,
};
