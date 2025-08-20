// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expenses.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Expenses _$ExpensesFromJson(Map<String, dynamic> json) =>
    Expenses(json['exp_id'] as String?, json['exp_date'] as String?);

Map<String, dynamic> _$ExpensesToJson(Expenses instance) => <String, dynamic>{
  'exp_id': instance.expId,
  'exp_date': instance.expDate,
};
