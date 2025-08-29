import 'package:json_annotation/json_annotation.dart';

part 'image.item.g.dart';

///
/// [ImageItem]
///
@JsonSerializable(createToJson: true, explicitToJson: true)
class ImageItem {
  ///
  static ImageItem fromJson(Map<String, dynamic> json) =>
      _$ImageItemFromJson(json);

  /// Connect the generated [_$ImageItemToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$ImageItemToJson(this);

  final int? id;

  final String? original;

  final String? thumb;

  ImageItem(this.id, this.original, this.thumb);
}
