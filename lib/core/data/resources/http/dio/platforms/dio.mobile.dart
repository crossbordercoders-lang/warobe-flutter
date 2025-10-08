import 'package:dio/io.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dio/transformers/json_transformer.dart';

///
/// [DioPlatform]
///
class DioPlatform extends DioForNative {
  ///
  /// Constructor
  ///
  DioPlatform([super.options]) {
    transformer = JsonTransformer();
  }
}
