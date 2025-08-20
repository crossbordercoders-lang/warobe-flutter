import 'package:dio/dio.dart' show Dio, Options, RequestOptions, ResponseType;
import 'package:retrofit/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/app/kernel/application.dart';
import 'package:wardrobe_flutter/core/data/models/setup.model.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dio/dio.client.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/setup.dto.dart';

part 'setup.endpoint.g.dart';

/// [SetupEndpoint]
/// Just an example class to show how to use it
@RestApi(parser: Parser.JsonSerializable)
abstract class SetupEndpoint {
  /// Factory to create an instance
  factory SetupEndpoint() {
    final DioClient dio = injector<DioClient>();
    return _SetupEndpoint(dio, baseUrl: Application().parameters.keysUrl);
  }

  /// getKeys
  @POST('getKeys')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: false})
  Future<List<Setup>> getSetUpKeys(@Body() List<SetupDTO> dto);
}
