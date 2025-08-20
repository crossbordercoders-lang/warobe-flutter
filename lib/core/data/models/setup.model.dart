import 'package:json_annotation/json_annotation.dart';

part 'setup.model.g.dart';

///
/// [Setup]
///
@JsonSerializable(createToJson: true, explicitToJson: true)
class Setup {
  ///
  static Setup fromJson(Map<String, dynamic> json) => _$SetupFromJson(json);

  /// Connect the generated [_$SetupToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$SetupToJson(this);

  @JsonKey(name: 'api_client_id')
  final String? clientId;
  @JsonKey(name: 'api_client_secret')
  final String? clientSecret;
  @JsonKey(name: 'api_company_id')
  final String? companyId;
  @JsonKey(name: 'api_env_id')
  final String? envId;
  @JsonKey(name: 'api_full_url')
  final String? fullUrl;
  @JsonKey(name: 'odata_company_name')
  final String? companyName;
  @JsonKey(name: 'so_exp_url')
  final String? soExpUrl;

  Setup(
    this.clientId,
    this.clientSecret,
    this.companyId,
    this.envId,
    this.fullUrl,
    this.companyName,
    this.soExpUrl,
  );
}
