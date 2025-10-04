// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Item _$ItemFromJson(Map<String, dynamic> json) => Item(
  id: (json['id'] as num?)?.toInt(),
  name: json['first_name'] as String?,
  isRequired: json['is_required'] as bool?,
  subCategories: (json['subcategories'] as List<dynamic>?)
      ?.map((e) => Item.fromJson(e as Map<String, dynamic>))
      .toList(),
  colorCode: json['color_code'] as String?,
);

Map<String, dynamic> _$ItemToJson(Item instance) => <String, dynamic>{
  'id': instance.id,
  'first_name': instance.name,
  'color_code': instance.colorCode,
  'is_required': instance.isRequired,
  'subcategories': instance.subCategories?.map((e) => e.toJson()).toList(),
};
