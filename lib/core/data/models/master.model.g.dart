// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'master.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExpMaster _$ExpMasterFromJson(Map<String, dynamic> json) => ExpMaster(
  (json['data_currency'] as List<dynamic>?)
      ?.map((e) => ExpCurrency.fromJson(e as Map<String, dynamic>))
      .toList(),
  (json['data_dim1'] as List<dynamic>?)
      ?.map((e) => ExpDimension.fromJson(e as Map<String, dynamic>))
      .toList(),
  (json['data_dim2'] as List<dynamic>?)
      ?.map((e) => ExpDimension.fromJson(e as Map<String, dynamic>))
      .toList(),
  (json['data_dim3'] as List<dynamic>?)
      ?.map((e) => ExpDimension.fromJson(e as Map<String, dynamic>))
      .toList(),
  (json['data_dim4'] as List<dynamic>?)
      ?.map((e) => ExpDimension.fromJson(e as Map<String, dynamic>))
      .toList(),
  (json['data_exptype'] as List<dynamic>?)
      ?.map((e) => ExpType.fromJson(e as Map<String, dynamic>))
      .toList(),
  (json['data_tax'] as List<dynamic>?)
      ?.map((e) => ExpTax.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ExpMasterToJson(ExpMaster instance) => <String, dynamic>{
  'data_currency': instance.currencies?.map((e) => e.toJson()).toList(),
  'data_dim1': instance.dimCustomers?.map((e) => e.toJson()).toList(),
  'data_dim2': instance.dimBusinessUnits?.map((e) => e.toJson()).toList(),
  'data_dim3': instance.dimDepartments?.map((e) => e.toJson()).toList(),
  'data_dim4': instance.dimProjects?.map((e) => e.toJson()).toList(),
  'data_exptype': instance.expTypes?.map((e) => e.toJson()).toList(),
  'data_tax': instance.taxes?.map((e) => e.toJson()).toList(),
};

ExpCurrency _$ExpCurrencyFromJson(Map<String, dynamic> json) =>
    ExpCurrency(json['curr_code'] as String?, json['curr_desc'] as String?);

Map<String, dynamic> _$ExpCurrencyToJson(ExpCurrency instance) =>
    <String, dynamic>{'curr_code': instance.code, 'curr_desc': instance.desc};

ExpDimension _$ExpDimensionFromJson(Map<String, dynamic> json) => ExpDimension(
  json['dim_name'] as String?,
  json['dim_seq'] as String?,
  (json['dim_data'] as List<dynamic>?)
      ?.map((e) => Dimension.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ExpDimensionToJson(ExpDimension instance) =>
    <String, dynamic>{
      'dim_name': instance.name,
      'dim_seq': instance.seq,
      'dim_data': instance.data?.map((e) => e.toJson()).toList(),
    };

Dimension _$DimensionFromJson(Map<String, dynamic> json) =>
    Dimension(json['dim_id'] as String?, json['dim_desc'] as String?);

Map<String, dynamic> _$DimensionToJson(Dimension instance) => <String, dynamic>{
  'dim_id': instance.id,
  'dim_desc': instance.desc,
};

ExpType _$ExpTypeFromJson(Map<String, dynamic> json) =>
    ExpType(json['exp_type_id'] as String?, json['exp_type_desc'] as String?);

Map<String, dynamic> _$ExpTypeToJson(ExpType instance) => <String, dynamic>{
  'exp_type_id': instance.id,
  'exp_type_desc': instance.desc,
};

ExpTax _$ExpTaxFromJson(Map<String, dynamic> json) =>
    ExpTax(json['tax_code'] as String?, json['tax_pcnt'] as String?);

Map<String, dynamic> _$ExpTaxToJson(ExpTax instance) => <String, dynamic>{
  'tax_code': instance.code,
  'tax_pcnt': instance.percent,
};
