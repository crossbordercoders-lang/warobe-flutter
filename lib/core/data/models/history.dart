import 'package:json_annotation/json_annotation.dart';

part 'history.g.dart';

/// Enum for model_type with lowercase matching the API
enum ModelType { outfit, transaction }

@JsonSerializable(createToJson: true, explicitToJson: true)
class History {
  final int id;

  @JsonKey(
    name: "model_type",
    fromJson: _modelTypeFromJson,
    toJson: _modelTypeToJson,
  )
  final ModelType modelType;

  @JsonKey(name: "model_id")
  final int modelId;

  @JsonKey(name: "model_value")
  final String modelValue;

  final String summary;
  final String date;

  @JsonKey(name: "created_at")
  final String createdAt;

  History({
    required this.id,
    required this.modelType,
    required this.modelId,
    required this.modelValue,
    required this.summary,
    required this.date,
    required this.createdAt,
  });

  factory History.fromJson(Map<String, dynamic> json) =>
      _$HistoryFromJson(json);

  Map<String, dynamic> toJson() => _$HistoryToJson(this);

  /// Custom enum parsing from API (lowercase)
  static ModelType _modelTypeFromJson(String type) {
    switch (type.toLowerCase()) {
      case 'outfit':
        return ModelType.outfit;
      case 'transaction':
        return ModelType.transaction;
      default:
        throw Exception('Unknown model_type: $type');
    }
  }

  static String _modelTypeToJson(ModelType type) => type.name;
}
