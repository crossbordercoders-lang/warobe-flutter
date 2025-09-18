// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

History _$HistoryFromJson(Map<String, dynamic> json) => History(
  id: (json['id'] as num).toInt(),
  modelType: History._modelTypeFromJson(json['model_type'] as String),
  modelId: (json['model_id'] as num).toInt(),
  modelValue: json['model_value'] as String,
  summary: json['summary'] as String,
  date: json['date'] as String,
  createdAt: json['created_at'] as String,
);

Map<String, dynamic> _$HistoryToJson(History instance) => <String, dynamic>{
  'id': instance.id,
  'model_type': History._modelTypeToJson(instance.modelType),
  'model_id': instance.modelId,
  'model_value': instance.modelValue,
  'summary': instance.summary,
  'date': instance.date,
  'created_at': instance.createdAt,
};
