import 'package:json_annotation/json_annotation.dart';

part 'user.model.g.dart';

///
/// [User]
///
@JsonSerializable(explicitToJson: true, createToJson: true)
class User {
  ///
  static User fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  /// Connect the generated [_$UserToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$UserToJson(this);

  @JsonKey(name: 'Emp_Id')
  String? empId;

  @JsonKey(name: 'Emp_Name')
  String? empName;

  @JsonKey(name: 'Status')
  String? status;
}
