// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setup.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Setup _$SetupFromJson(Map<String, dynamic> json) => Setup(
  json['api_client_id'] as String?,
  json['api_client_secret'] as String?,
  json['api_company_id'] as String?,
  json['api_env_id'] as String?,
  json['api_full_url'] as String?,
  json['odata_company_name'] as String?,
  json['so_exp_url'] as String?,
);

Map<String, dynamic> _$SetupToJson(Setup instance) => <String, dynamic>{
  'api_client_id': instance.clientId,
  'api_client_secret': instance.clientSecret,
  'api_company_id': instance.companyId,
  'api_env_id': instance.envId,
  'api_full_url': instance.fullUrl,
  'odata_company_name': instance.companyName,
  'so_exp_url': instance.soExpUrl,
};
