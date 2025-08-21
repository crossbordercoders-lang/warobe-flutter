// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserUpdateDTO _$UserUpdateDTOFromJson(Map<String, dynamic> json) =>
    UserUpdateDTO(
      description: json['description'] as String,
      shouldApplyTva: json['should_apply_tva'] as bool,
    );

Map<String, dynamic> _$UserUpdateDTOToJson(UserUpdateDTO instance) =>
    <String, dynamic>{
      'description': instance.description,
      'should_apply_tva': instance.shouldApplyTva,
    };
