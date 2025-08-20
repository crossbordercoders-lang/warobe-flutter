// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User()
  ..empId = json['Emp_Id'] as String?
  ..empName = json['Emp_Name'] as String?
  ..status = json['Status'] as String?;

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
  'Emp_Id': instance.empId,
  'Emp_Name': instance.empName,
  'Status': instance.status,
};
