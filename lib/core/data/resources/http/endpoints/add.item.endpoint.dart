import 'dart:io';

import 'package:dio/dio.dart'
    show Dio, FormData, MultipartFile, Options, RequestOptions, ResponseType;
import 'package:retrofit/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/app/kernel/application.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dio/dio.client.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/add_to_wardrobe.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/item/add.item.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/data.response.dart';

part 'add.item.endpoint.g.dart';

/// [AddItemEndpoint]
/// Just an example class to show how to use it
@RestApi(parser: Parser.JsonSerializable)
abstract class AddItemEndpoint {
  /// Factory to create an instance
  factory AddItemEndpoint() {
    final DioClient dio = injector<DioClient>();
    return _AddItemEndpoint(dio, baseUrl: Application().parameters.serverUrl);
  }

  /// add items
  @POST('items')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,})
  Future<DataResponse> item(@Body() AddItemDTO dto);

  /// add items
  @PUT('items/{id}')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,})
  Future<DataResponse> update(@Path('id') int id, @Body() AddItemDTO dto);

  /// add item image
  @POST('items/{id}')
  @Headers(<String, dynamic>{'Content-Type': 'multipart/form-data'})
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,})
  @MultiPart()
  Future<DataResponse> image(
    @Path('id') int id,
    @Part(name: "image") File image, // or MultipartFile
  );

  /// add item image
  @POST('items/{id}/wardrobes')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,})
  Future<DataResponse> itemToWardrobe(
    @Path('id') int id,
    @Body() AddToWardrobeDTO dto,
  );

  /// delete item
  @DELETE('items/{item}')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,})
  Future<void> deleteItem(@Path('item') int id);

  /// delete item image
  @DELETE('items/{item}/image/{image}')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,})
  Future<DataResponse> deleteImage(
    @Path('item') int id,
    @Path('image') int imageId,
  );

  /// delete item image
  @GET('items')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,})
  Future<DataResponse> getItems(
    @Query('category_id') int? categoryId, {
    @Query('page') int page = 1,
    @Query('per_page') int perPage = 15,
  });
}
