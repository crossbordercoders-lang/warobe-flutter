import 'package:json_annotation/json_annotation.dart';

part 'packs.g.dart';

///
/// [Pack]
///
@JsonSerializable(createToJson: true, explicitToJson: true)
class Pack {
  final int id;

  @JsonKey(name: "package_type")
  final String packageType;

  final String name;
  final double price;

  @JsonKey(name: "price_cents")
  final int priceCents;

  final String currency;
  final int credits;

  Pack({
    required this.id,
    required this.packageType,
    required this.name,
    required this.price,
    required this.priceCents,
    required this.currency,
    required this.credits,
  });

  /// Factory constructor for creating a new `Pack` instance from a map.
  factory Pack.fromJson(Map<String, dynamic> json) => _$PackFromJson(json);

  /// Convert this `Pack` into a map.
  Map<String, dynamic> toJson() => _$PackToJson(this);
}
