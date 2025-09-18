import 'package:flutter/foundation.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:wardrobe_flutter/app/kernel/serialization.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/data_loader.abstract.dart';

part 'data.response.g.dart';

/// Class representing a response
@JsonSerializable(fieldRename: FieldRename.snake)
class DataResponse {
  ///
  static DataResponse fromJson(Map<String, dynamic> json) =>
      _$DataResponseFromJson(json);

  /// Connect the generated [_$DataResponseToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$DataResponseToJson(this);

  /// data
  @JsonKey(name: 'data')
  final dynamic body;

  /// pagination
  final Meta? meta;

  @JsonKey(name: 'url')
  final String? purchaseUrl;

  /// constructor
  DataResponse(this.body, this.meta, this.purchaseUrl);

  /// Get data

  T? data<T>(T Function(Map<String, dynamic>) fromJson) {
    return AppSerialization().deserialize<T>(body, fromJson);
  }

  /// Get list data
  List<T>? manyData<T>(T Function(Map<String, dynamic>) fromJson) {
    List<T>? data;
    if (body is Iterable) {
      data = <T>[];
      // ignore: always_specify_types
      for (var item in body) {
        // ignore: always_specify_types
        final value = AppSerialization().deserialize<T>(item, fromJson);
        if (value != null) data.add(value);
      }
    }

    return data;
  }

  /// Get data

  Future<T?> computeData<T>(T Function(Map<String, dynamic>) fromJson) {
    return compute((Object? m) {
      return AppSerialization().deserialize<T>(body, fromJson);
    }, body);
  }
}

///
/// [Pagination]
///
@JsonSerializable(fieldRename: FieldRename.snake)
class Pagination implements IPaginableData {
  ///
  static Pagination fromJson(Map<String, dynamic> json) =>
      _$PaginationFromJson(json);

  /// Connect the generated [_$PaginationToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$PaginationToJson(this);

  ///
  /// Total of items
  ///
  final int total;

  ///
  /// Number of items in the response
  ///
  final int count;

  ///
  /// Number of items per page/request
  ///
  final int perPage;

  ///
  /// Current page
  ///
  final int currentPage;

  ///
  /// Number of pages
  ///
  final int totalPages;

  ///
  /// Link to the next page/request uri
  ///
  final String? nextLink;

  ///
  /// Constructor
  ///
  const Pagination({
    required this.total,
    required this.count,
    required this.currentPage,
    required this.perPage,
    required this.totalPages,
    this.nextLink,
  });

  /// Factory for initial Pagination
  factory Pagination.initial({int perPage = 20}) {
    return Pagination(
      total: 0,
      count: 0,
      currentPage: 0,
      perPage: perPage,
      totalPages: 0,
    );
  }

  ///
  /// Check if there's a next page
  ///
  bool get hasNext => (currentPage + 1) < totalPages;

  ///
  /// check next page if currentPage starts from 1
  ///
  bool get hasNextPageCount => (currentPage + 1) <= totalPages;

  ///
  ///  next page
  ///
  int? get nextPage => hasNext ? currentPage + 1 : null;

  ///
  ///  next page if currentPage starts from 1
  ///
  int? get nextPageCount => hasNextPageCount ? currentPage + 1 : null;

  @override
  bool get hasNextPage => hasNext;
}

///
/// [Meta]
///
@JsonSerializable(fieldRename: FieldRename.snake)
class Meta {
  ///
  static Meta fromJson(Map<String, dynamic> json) => _$MetaFromJson(json);

  /// Connect the generated [_$MetaToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$MetaToJson(this);

  ///
  /// Total of items
  ///
  final Pagination pagination;

  ///
  /// Constructor
  ///
  const Meta({required this.pagination});
}
