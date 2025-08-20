// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exp.dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExpRequestDTO _$ExpRequestDTOFromJson(Map<String, dynamic> json) =>
    ExpRequestDTO(json['emp_id'] as String, json['request_type'] as String);

Map<String, dynamic> _$ExpRequestDTOToJson(ExpRequestDTO instance) =>
    <String, dynamic>{'emp_id': instance.empId, 'request_type': instance.type};
