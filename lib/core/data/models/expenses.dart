import 'package:json_annotation/json_annotation.dart';

part 'expenses.g.dart';

///
/// [Expenses]
///
@JsonSerializable(createToJson: true, explicitToJson: true)
class Expenses {
  ///
  static Expenses fromJson(Map<String, dynamic> json) => _$ExpensesFromJson(json);

  /// Connect the generated [_$ExpensesToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$ExpensesToJson(this);

  @JsonKey(name: 'exp_id')
  final String? expId;

  @JsonKey(name: 'exp_date')
  final String? expDate;

  Expenses(this.expId, this.expDate);
}
