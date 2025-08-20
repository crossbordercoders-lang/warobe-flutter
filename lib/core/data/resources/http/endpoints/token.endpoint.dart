import 'dart:collection';

import 'package:dio/dio.dart' show Dio, Options, RequestOptions, ResponseType;
import 'package:retrofit/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/app/kernel/application.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dio/dio.client.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/responses/token.dto.dart';

part 'token.endpoint.g.dart';

/// [TokenEndpoint]
/// Just an example class to show how to use it
@RestApi(parser: Parser.JsonSerializable)
abstract class TokenEndpoint {
  /// Factory to create an instance
  factory TokenEndpoint() {
    final DioClient dio = injector<DioClient>();
    return _TokenEndpoint(dio, baseUrl: Application().parameters.tokenUrl);
  }

  @POST('{env_id}/oauth2/v2.0/token')
  @Headers(<String, dynamic>{
    'Content-Type': 'application/x-www-form-urlencoded',
  })
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: false})
  Future<TokenResponseDTO> getAccessToken(
    @Body() HashMap<String, String> map,
    @Path('env_id') String? envId,
  );
}
