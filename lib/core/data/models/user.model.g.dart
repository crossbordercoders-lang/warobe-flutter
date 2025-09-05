// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User()
  ..id = (json['id'] as num).toInt()
  ..firstName = json['first_name'] as String?
  ..lastName = json['last_name'] as String?
  ..email = json['email'] as String?
  ..phone = json['phone_number'] as String?
  ..countryCode = json['country_code'] as String?
  ..userName = json['username'] as String?
  ..gender = const GenderConverter().fromJson((json['gender'] as num?)?.toInt())
  ..isPhoneVerified = json['is_phone_verified'] as bool?
  ..birthYear = json['birth_year'] as String?
  ..terms = (json['terms_agree'] as num?)?.toInt()
  ..avatar = json['avatar'] as String?
  ..credits = const StringOrIntToIntConverter().fromJson(json['credits'])
  ..itemCount = (json['items_count'] as num?)?.toInt()
  ..outfitsCount = (json['outfits_count'] as num?)?.toInt();

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
  'id': instance.id,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'email': instance.email,
  'phone_number': instance.phone,
  'country_code': instance.countryCode,
  'username': instance.userName,
  'gender': _$JsonConverterToJson<int?, Gender>(
    instance.gender,
    const GenderConverter().toJson,
  ),
  'is_phone_verified': instance.isPhoneVerified,
  'birth_year': instance.birthYear,
  'terms_agree': instance.terms,
  'avatar': instance.avatar,
  'credits': _$JsonConverterToJson<Object?, int>(
    instance.credits,
    const StringOrIntToIntConverter().toJson,
  ),
  'items_count': instance.itemCount,
  'outfits_count': instance.outfitsCount,
};

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
