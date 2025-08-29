// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'image.item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ImageItem _$ImageItemFromJson(Map<String, dynamic> json) => ImageItem(
  (json['id'] as num?)?.toInt(),
  json['original'] as String?,
  json['thumb'] as String?,
);

Map<String, dynamic> _$ImageItemToJson(ImageItem instance) => <String, dynamic>{
  'id': instance.id,
  'original': instance.original,
  'thumb': instance.thumb,
};
