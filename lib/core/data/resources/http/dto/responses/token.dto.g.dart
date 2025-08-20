// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'token.dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TokenResponseDTO _$TokenResponseDTOFromJson(Map<String, dynamic> json) =>
    TokenResponseDTO(
      json['token_type'] as String?,
      (json['expires_in'] as num?)?.toInt(),
      (json['ext_expires_in'] as num?)?.toInt(),
      json['access_token'] as String?,
    );

Map<String, dynamic> _$TokenResponseDTOToJson(TokenResponseDTO instance) =>
    <String, dynamic>{
      'token_type': instance.tokenType,
      'expires_in': instance.expiresIn,
      'ext_expires_in': instance.extExpiresIn,
      'access_token': instance.accessToken,
    };
