import 'package:json_annotation/json_annotation.dart';
import 'package:wardrobe_flutter/core/basics/mixins/serializable.mixin.dart';

part 'user.dto.g.dart';

///
/// [UserUpdateDTO]
///
@JsonSerializable(fieldRename: FieldRename.snake)
class UserUpdateDTO with SerializableMixin {
  ///
  static UserUpdateDTO fromJson(Map<String, dynamic> json) =>
      _$UserUpdateDTOFromJson(json);

  /// Connect the generated [_$UserUpdateDTOToJson] function to the `toJson` method.
  @override
  Map<String, dynamic> toJson() => _$UserUpdateDTOToJson(this);

  ///
  /// description
  ///
  final String description;

  ///
  /// shouldApplyTva
  ///
  final bool shouldApplyTva;

  ///
  /// Constructor
  ///
  UserUpdateDTO({required this.description, required this.shouldApplyTva});
}
