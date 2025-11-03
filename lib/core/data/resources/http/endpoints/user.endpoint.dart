import 'dart:io';

import 'package:dio/dio.dart'
    show Dio, FormData, MultipartFile, Options, RequestOptions, ResponseType;
import 'package:retrofit/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/app/kernel/application.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dio/dio.client.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/update.request.dto.dart';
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
  @PATCH('users/me')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{
    DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,
  })
  Future<DataResponse> update(@Body() UpdateRequestDTO dto);

  /// add item image
  @POST('users/me/avatar')
  @Headers(<String, dynamic>{'Content-Type': 'multipart/form-data'})
  @Extra(<String, Object>{
    DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,
  })
  @MultiPart()
  Future<DataResponse> avatar(@Part(name: "avatar") File avatar);

  /// Delete my account
  @DELETE('users/delete')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{
    DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,
  })
  Future<void> deleteAccount();

  /// Authentication
  @GET('packs')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{
    DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,
  })
  Future<DataResponse> packs();

  /// Authentication
  @GET('users/histories')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{
    DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,
  })
  Future<DataResponse> histories();

  /// Authentication
  @POST('pack/{id}/purchase')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{
    DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,
  })
  Future<DataResponse> purchase(@Path('id') int id);
}
