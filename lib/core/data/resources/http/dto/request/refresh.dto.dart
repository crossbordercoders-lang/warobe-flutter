import 'package:json_annotation/json_annotation.dart';

part 'refresh.dto.g.dart';

///
/// [RefreshDTO]
///
@JsonSerializable(createToJson: true, explicitToJson: true)
class RefreshRequestDTO {
  ///
  static RefreshRequestDTO fromJson(Map<String, dynamic> json) =>
      _$RefreshRequestDTOFromJson(json);

  /// Connect the generated [_$RefreshRequestDTOToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$RefreshRequestDTOToJson(this);

  ///
  /// userId
  ///
  @JsonKey(name: 'refresh_token')
  final String refreshToken;

  ///
  /// Constructor
  ///
  RefreshRequestDTO(this.refreshToken);
}
