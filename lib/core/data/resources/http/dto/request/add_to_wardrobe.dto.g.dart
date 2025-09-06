// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_to_wardrobe.dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddToWardrobeDTO _$AddToWardrobeDTOFromJson(Map<String, dynamic> json) =>
    AddToWardrobeDTO(
      wardrobes: (json['wardrobes'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$AddToWardrobeDTOToJson(AddToWardrobeDTO instance) =>
    <String, dynamic>{'wardrobes': instance.wardrobes};
