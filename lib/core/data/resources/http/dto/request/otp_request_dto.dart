import 'package:json_annotation/json_annotation.dart';

part 'otp_request_dto.g.dart';

@JsonSerializable()
class OtpRequestDTO {
  final String code;

  OtpRequestDTO({required this.code});

  factory OtpRequestDTO.fromJson(Map<String, dynamic> json) =>
      _$OtpRequestDTOFromJson(json);

  Map<String, dynamic> toJson() => _$OtpRequestDTOToJson(this);
}
