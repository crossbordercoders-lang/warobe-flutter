// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Item _$ItemFromJson(Map<String, dynamic> json) => Item(
  (json['id'] as num?)?.toInt(),
  json['first_name'] as String?,
  json['is_required'] as bool?,
);

Map<String, dynamic> _$ItemToJson(Item instance) => <String, dynamic>{
  'id': instance.id,
  'first_name': instance.name,
  'is_required': instance.isRequired,
};
