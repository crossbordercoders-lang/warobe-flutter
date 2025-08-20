import 'package:json_annotation/json_annotation.dart';

part 'master.model.g.dart';

///
/// [ExpMaster]
///
@JsonSerializable(createToJson: true, explicitToJson: true)
class ExpMaster {
  ///
  static ExpMaster fromJson(Map<String, dynamic> json) =>
      _$ExpMasterFromJson(json);

  /// Connect the generated [_$ExpMasterToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$ExpMasterToJson(this);

  @JsonKey(name: 'data_currency')
  final List<ExpCurrency>? currencies;
  @JsonKey(name: 'data_dim1')
  final List<ExpDimension>? dimCustomers;
  @JsonKey(name: 'data_dim2')
  final List<ExpDimension>? dimBusinessUnits;
  @JsonKey(name: 'data_dim3')
  final List<ExpDimension>? dimDepartments;
  @JsonKey(name: 'data_dim4')
  final List<ExpDimension>? dimProjects;
  @JsonKey(name: 'data_exptype')
  final List<ExpType>? expTypes;
  @JsonKey(name: 'data_tax')
  final List<ExpTax>? taxes;

  ExpMaster(
    this.currencies,
    this.dimCustomers,
    this.dimBusinessUnits,
    this.dimDepartments,
    this.dimProjects,
    this.expTypes,
    this.taxes,
  );
}

@JsonSerializable(createToJson: true, explicitToJson: true)
class ExpCurrency {
  ///
  static ExpCurrency fromJson(Map<String, dynamic> json) =>
      _$ExpCurrencyFromJson(json);

  /// Connect the generated [_$ExpCurrencyToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$ExpCurrencyToJson(this);

  @JsonKey(name: 'curr_code')
  final String? code;
  @JsonKey(name: 'curr_desc')
  final String? desc;

  ExpCurrency(this.code, this.desc);
}

@JsonSerializable(createToJson: true, explicitToJson: true)
class ExpDimension {
  ///
  static ExpDimension fromJson(Map<String, dynamic> json) =>
      _$ExpDimensionFromJson(json);

  /// Connect the generated [_$ExpDimensionToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$ExpDimensionToJson(this);

  @JsonKey(name: 'dim_name')
  final String? name;
  @JsonKey(name: 'dim_seq')
  final String? seq;
  @JsonKey(name: 'dim_data')
  final List<Dimension>? data;

  ExpDimension(this.name, this.seq, this.data);
}

@JsonSerializable(createToJson: true, explicitToJson: true)
class Dimension {
  ///
  static Dimension fromJson(Map<String, dynamic> json) =>
      _$DimensionFromJson(json);

  /// Connect the generated [_$DimensionToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$DimensionToJson(this);

  @JsonKey(name: 'dim_id')
  final String? id;
  @JsonKey(name: 'dim_desc')
  final String? desc;

  Dimension(this.id, this.desc);
}

@JsonSerializable(createToJson: true, explicitToJson: true)
class ExpType {
  ///
  static ExpType fromJson(Map<String, dynamic> json) => _$ExpTypeFromJson(json);

  /// Connect the generated [_$ExpTypeToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$ExpTypeToJson(this);

  @JsonKey(name: 'exp_type_id')
  final String? id;
  @JsonKey(name: 'exp_type_desc')
  final String? desc;

  ExpType(this.id, this.desc);
}

@JsonSerializable(createToJson: true, explicitToJson: true)
class ExpTax {
  ///
  static ExpTax fromJson(Map<String, dynamic> json) => _$ExpTaxFromJson(json);

  /// Connect the generated [_$ExpTaxToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$ExpTaxToJson(this);

  @JsonKey(name: 'tax_code')
  final String? code;
  @JsonKey(name: 'tax_pcnt')
  final String? percent;

  ExpTax(this.code, this.percent);
}
