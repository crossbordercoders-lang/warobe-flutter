import 'dart:typed_data';

import 'package:dio/dio.dart' show Dio, Options, RequestOptions, ResponseType;
import 'package:retrofit/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/app/kernel/application.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dio/dio.client.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/user/user.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/data.response.dart';

part 'user.endpoint.g.dart';

/// [UserEndpoint]
/// Just an example class to show how to use it
@RestApi(parser: Parser.JsonSerializable)
abstract class UserEndpoint {
  /// Factory to create an instance
  factory UserEndpoint() {
    final DioClient dio = injector<DioClient>();
    return _UserEndpoint(dio, baseUrl: Application().parameters.serverUrl);
  }

  /// Authentication
  @GET('users/me')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{
    DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,
  })
  Future<DataResponse> me();

  /// Update
  @PUT('users/me')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{
    DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,
  })
  Future<DataResponse> update(@Body() UserUpdateDTO updateDTO);
}
