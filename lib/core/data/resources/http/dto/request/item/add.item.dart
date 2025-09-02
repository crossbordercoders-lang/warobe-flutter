import 'package:wardrobe_flutter/core/data/models/item.dart';

///
/// [AddItem]
///
class AddItem {
  ///
  /// name
  ///
  String? name;

  ///
  /// name
  ///
  String? file;

  ///
  /// category
  ///
  Item? category;

  ///
  /// pattern
  ///
  Item? pattern;

  ///
  /// season
  ///
  Item? season;

  ///
  /// occasion
  ///
  Item? occasion;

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
