// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'packs.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Pack _$PackFromJson(Map<String, dynamic> json) => Pack(
  id: (json['id'] as num).toInt(),
  packageType: json['package_type'] as String,
  name: json['name'] as String,
  price: (json['price'] as num).toDouble(),
  priceCents: (json['price_cents'] as num).toInt(),
  currency: json['currency'] as String,
  credits: (json['credits'] as num).toInt(),
);

Map<String, dynamic> _$PackToJson(Pack instance) => <String, dynamic>{
  'id': instance.id,
  'package_type': instance.packageType,
  'name': instance.name,
  'price': instance.price,
  'price_cents': instance.priceCents,
  'currency': instance.currency,
  'credits': instance.credits,
};
