import 'package:json_annotation/json_annotation.dart';

part 'item.g.dart';

///
/// [Item]
///
@JsonSerializable(createToJson: true, explicitToJson: true)
class Item {
  ///
  static Item fromJson(Map<String, dynamic> json) {
    // Normalize first_name and name → map both to 'first_name'
    final normalizedJson = Map<String, dynamic>.from(json);
    if (json['first_name'] == null && json['name'] != null) {
      normalizedJson['first_name'] = json['name'];
    }
    return _$ItemFromJson(normalizedJson);
  }

  /// Connect the generated [_$ItemToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$ItemToJson(this);

  @JsonKey(name: 'id')
  final int? id;

  @JsonKey(name: 'first_name')
  final String? name;

  @JsonKey(name: 'color_code')
  final String? colorCode;

  @JsonKey(name: 'is_required')
  final bool? isRequired;

  @JsonKey(name: 'subcategories')
  final List<Item>? subCategories;

  Item({this.id, this.name, this.isRequired, this.subCategories, this.colorCode});

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Item && other.id == id);

  @override
  int get hashCode => id.hashCode;
}
