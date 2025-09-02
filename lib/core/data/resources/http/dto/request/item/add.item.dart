import 'package:wardrobe_flutter/core/data/models/item.dart';

///
/// [AddItem]
///
class AddItem {
  ///
  /// name
  ///
  final String? name;

  ///
  /// name
  ///
  final String? file;

  ///
  /// category
  ///
  final Item? category;

  ///
  /// pattern
  ///
  final Item? pattern;

  ///
  /// season
  ///
  final Item? season;

  ///
  /// occasion
  ///
  final Item? occasion;

  ///
  /// Constructor
  ///
  AddItem({
    this.name,
    this.category,
    this.pattern,
    this.season,
    this.occasion,
    this.file,
  });
}
