// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Expense _$ExpenseFromJson(Map<String, dynamic> json) => Expense(
  expclId: json['expcl_id'] as String?,
  expEmpId: json['exp_emp_id'] as String?,
  expDate: json['exp_date'] as String?,
  expTypeId: json['exp_type_id'] as String?,
  expRemarks: json['exp_remarks'] as String?,
  expAmt: json['exp_amt'] as String?,
  dim1: json['dim1'] as String?,
  dim2: json['dim2'] as String?,
  dim3: json['dim3'] as String?,
  dim4: json['dim4'] as String?,
  currCode: json['curr_code'] as String?,
  currExcrate: json['curr_excrate'] as String?,
  expTaxPct: json['exp_tax_pct'] as String?,
  expTaxCode: json['exp_tax_code'] as String?,
  expTaxAmt: json['exp_tax_amt'] as String?,
  linePic: json['line_pic'] as String?,
);

Map<String, dynamic> _$ExpenseToJson(Expense instance) => <String, dynamic>{
  'expcl_id': instance.expclId,
  'exp_emp_id': instance.expEmpId,
  'exp_date': instance.expDate,
  'exp_type_id': instance.expTypeId,
  'exp_remarks': instance.expRemarks,
  'exp_amt': instance.expAmt,
  'dim1': instance.dim1,
  'dim2': instance.dim2,
  'dim3': instance.dim3,
  'dim4': instance.dim4,
  'curr_code': instance.currCode,
  'curr_excrate': instance.currExcrate,
  'exp_tax_pct': instance.expTaxPct,
  'exp_tax_code': instance.expTaxCode,
  'exp_tax_amt': instance.expTaxAmt,
  'line_pic': instance.linePic,
};
