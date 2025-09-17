// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Item _$ItemFromJson(Map<String, dynamic> json) => Item(
  (json['id'] as num?)?.toInt(),
  json['first_name'] as String?,
  json['is_required'] as bool?,
  (json['subcategories'] as List<dynamic>?)
      ?.map((e) => Item.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ItemToJson(Item instance) => <String, dynamic>{
  'id': instance.id,
  'first_name': instance.name,
  'is_required': instance.isRequired,
  'subcategories': instance.subCategories?.map((e) => e.toJson()).toList(),
};
