import 'package:dio/dio.dart' show Dio, Options, RequestOptions, ResponseType;
import 'package:retrofit/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/app/kernel/application.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dio/dio.client.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/data.response.dart';

part 'categories.endpoint.g.dart';

/// [CategoriesEndpoint]
/// Just an example class to show how to use it
@RestApi(parser: Parser.JsonSerializable)
abstract class CategoriesEndpoint {
  /// Factory to create an instance
  factory CategoriesEndpoint() {
    final DioClient dio = injector<DioClient>();
    return _CategoriesEndpoint(
      dio,
      baseUrl: Application().parameters.serverUrl,
    );
  }

  /// categories
  @GET('categories')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,})
  Future<DataResponse> categories();
}
