import 'dart:io';

import 'package:dio/dio.dart'
    show Dio, FormData, MultipartFile, Options, RequestOptions, ResponseType;
import 'package:retrofit/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/app/kernel/application.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dio/dio.client.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/edit_wardrobe.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/data.response.dart';

part 'closet.endpoint.g.dart';

/// [ClosetEndpoint]
/// Just an example class to show how to use it
@RestApi(parser: Parser.JsonSerializable)
abstract class ClosetEndpoint {
  /// Factory to create an instance
  factory ClosetEndpoint() {
    final DioClient dio = injector<DioClient>();
    return _ClosetEndpoint(dio, baseUrl: Application().parameters.serverUrl);
  }

  /// add outfits
  @POST('wardrobes')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{
    DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,
  })
  Future<DataResponse> createCloset(
    @Body() EditWardrobeDTO dto, {
    @Query('include') String include = 'outfits,items',
  });

  /// add item image
  @POST('wardrobes/{id}')
  @Headers(<String, dynamic>{'Content-Type': 'multipart/form-data'})
  @Extra(<String, Object>{
    DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,
  })
  @MultiPart()
  Future<DataResponse> closetImage(
    @Path('id') int id,
    @Part(name: "image") File image, {
    @Query('include') String include = 'outfits,items',
  });

  /// add outfits
  @GET('colors')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{
    DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,
  })
  Future<DataResponse> getColors();

  /// add outfits
  @PUT('wardrobes/{id}')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{
    DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,
  })
  Future<DataResponse> editCloset(
    @Path('id') int closetId,
    @Body() EditWardrobeDTO dto, {
    @Query('include') String include = 'outfits,items',
  });

  /// delete
  @DELETE('wardrobes/{id}')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{
    DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,
  })
  Future<void> delete(@Path('id') int id);

  /// get outfits
  @GET('wardrobes')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{
    DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,
  })
  Future<DataResponse> getClosets({
    @Query('page') int page = 1,
    @Query('per_page') int perPage = 10,
    @Query('include') String include = 'outfits,items',
  });

  /// get outfits
  @GET('home-wardrobes')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{
    DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,
  })
  Future<DataResponse> getHomeClosets({
    @Query('page') int page = 1,
    @Query('per_page') int perPage = 10,
    @Query('include') String include = 'outfits,items',
  });

  /// get outfits
  @GET('list-wardrobes')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{
    DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,
  })
  Future<DataResponse> listWardrobes({
    @Query('include') String include = 'outfits,items',
  });

  /// get outfits
  @GET('wardrobes/{id}')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{
    DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,
  })
  Future<DataResponse> getCloset(
    @Path('id') int id, {
    @Query('include') String include = 'outfits,items',
  });
}
