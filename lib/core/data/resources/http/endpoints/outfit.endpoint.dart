import 'package:dio/dio.dart' show Dio, Options, RequestOptions, ResponseType;
import 'package:retrofit/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/app/kernel/application.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dio/dio.client.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/add_to_wardrobe.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/outfit/outfit.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/data.response.dart';

part 'outfit.endpoint.g.dart';

/// [OutfitEndpoint]
/// Just an example class to show how to use it
@RestApi(parser: Parser.JsonSerializable)
abstract class OutfitEndpoint {
  /// Factory to create an instance
  factory OutfitEndpoint() {
    final DioClient dio = injector<DioClient>();
    return _OutfitEndpoint(dio, baseUrl: Application().parameters.serverUrl);
  }

  /// add outfits
  @POST('outfits')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,})
  Future<DataResponse> outfits(@Body() OutfitDTO dto);

  /// add outfits
  @POST('outfits/{id}/wardrobes')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,})
  Future<DataResponse> outfitToCloset(
    @Path('id') int closetId,
    @Body() AddToWardrobeDTO dto,
  );

  /// add item image
  @PUT('outfits/{id}/save')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,})
  Future<DataResponse> save();

  /// add item image
  @PUT('outfits/{id}')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,})
  Future<DataResponse> update(
    @Path('id') int id,
    @Body() AddToWardrobeDTO dto, {
    @Query('include') String include = 'seasons,occasions,wardrobes',
  });

  /// delete outfits
  @DELETE('outfits/{id}')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,})
  Future<void> deleteOutfit(@Path('id') int id);

  /// get outfits
  @GET('outfits')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,})
  Future<DataResponse> getOutfits({
    @Query('page') int page = 1,
    @Query('per_page') int perPage = 15,
    @Query('include') String include = 'seasons,occasions,wardrobes',
  });

  /// get outfits
  @GET('outfits/{id}')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,})
  Future<DataResponse> outfit(
    @Path('id') int id, {
    @Query('include')
    String include = 'seasons,occasions,wardrobe_items,wardrobes',
  });
}
