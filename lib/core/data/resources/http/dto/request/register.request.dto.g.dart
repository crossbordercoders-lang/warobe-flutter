// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register.request.dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterRequestDTO _$RegisterRequestDTOFromJson(Map<String, dynamic> json) =>
    RegisterRequestDTO(
      username: json['username'] as String,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      gender: (json['gender'] as num).toInt(),
      email: json['email'] as String,
      countryCode: json['country_code'] as String,
      phoneNumber: json['phone_number'] as String,
      password: json['password'] as String,
      birthYear: json['birth_year'] as String,
      termsAgree: json['terms_agree'] as bool,
    );

Map<String, dynamic> _$RegisterRequestDTOToJson(RegisterRequestDTO instance) =>
    <String, dynamic>{
      'username': instance.username,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'gender': instance.gender,
      'email': instance.email,
      'country_code': instance.countryCode,
      'phone_number': instance.phoneNumber,
      'password': instance.password,
      'birth_year': instance.birthYear,
      'terms_agree': instance.termsAgree,
    };
