// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_to_wardrobe.dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddToWardrobeDTO _$AddToWardrobeDTOFromJson(Map<String, dynamic> json) =>
    AddToWardrobeDTO(
      seasons: (json['seasons'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      occasions: (json['occasions'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      isLiked: json['is_liked'] as bool?,
      review: json['review'] as String?,
      wardrobes: (json['wardrobes'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$AddToWardrobeDTOToJson(AddToWardrobeDTO instance) =>
    <String, dynamic>{
      'wardrobes': instance.wardrobes,
      'seasons': instance.seasons,
      'occasions': instance.occasions,
      'is_liked': instance.isLiked,
      'review': instance.review,
    };
