import 'package:json_annotation/json_annotation.dart';

part 'expense_model.g.dart';

@JsonSerializable(explicitToJson: true, createToJson: true)
class Expense {
  @JsonKey(name: 'expcl_id')
  final String? expclId;

  @JsonKey(name: 'exp_emp_id')
  final String? expEmpId;

  @JsonKey(name: 'exp_date')
  final String? expDate;

  @JsonKey(name: 'exp_type_id')
  final String? expTypeId;

  @JsonKey(name: 'exp_remarks')
  final String? expRemarks;

  @JsonKey(name: 'exp_amt')
  final String? expAmt;

  @JsonKey(name: 'dim1')
  final String? dim1;

  @JsonKey(name: 'dim2')
  final String? dim2;

  @JsonKey(name: 'dim3')
  final String? dim3;

  @JsonKey(name: 'dim4')
  final String? dim4;

  @JsonKey(name: 'curr_code')
  final String? currCode;

  @JsonKey(name: 'curr_excrate')
  final String? currExcrate;

  @JsonKey(name: 'exp_tax_pct')
  final String? expTaxPct;

  @JsonKey(name: 'exp_tax_code')
  final String? expTaxCode;

  @JsonKey(name: 'exp_tax_amt')
  final String? expTaxAmt;

  @JsonKey(name: 'line_pic')
  final String? linePic;

  Expense({
    this.expclId,
    this.expEmpId,
    this.expDate,
    this.expTypeId,
    this.expRemarks,
    this.expAmt,
    this.dim1,
    this.dim2,
    this.dim3,
    this.dim4,
    this.currCode,
    this.currExcrate,
    this.expTaxPct,
    this.expTaxCode,
    this.expTaxAmt,
    this.linePic,
  });

  /// Factory method to create an object from JSON
  factory Expense.fromJson(Map<String, dynamic> json) =>
      _$ExpenseFromJson(json);

  /// Converts the object into a JSON map
  Map<String, dynamic> toJson() => _$ExpenseToJson(this);
}
