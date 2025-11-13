// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'edit_wardrobe.dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EditWardrobeDTO _$EditWardrobeDTOFromJson(Map<String, dynamic> json) =>
    EditWardrobeDTO(
      name: json['name'] as String?,
      outfits: (json['outfits'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      colorId: (json['color_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$EditWardrobeDTOToJson(EditWardrobeDTO instance) =>
    <String, dynamic>{
      'name': instance.name,
      'color_id': instance.colorId,
      'outfits': instance.outfits,
      'items': instance.items,
    };
