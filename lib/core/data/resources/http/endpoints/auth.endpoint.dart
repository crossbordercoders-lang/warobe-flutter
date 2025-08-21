import 'package:dio/dio.dart' show Dio, Options, RequestOptions, ResponseType;
import 'package:retrofit/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/app/kernel/application.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dio/dio.client.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/login.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/refresh.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/responses/login.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/data.response.dart';

part 'auth.endpoint.g.dart';

/// [AuthEndpoint]
/// Just an example class to show how to use it
@RestApi(parser: Parser.JsonSerializable)
abstract class AuthEndpoint {
  /// Factory to create an instance
  factory AuthEndpoint() {
    final DioClient dio = injector<DioClient>();
    return _AuthEndpoint(dio, baseUrl: Application().parameters.serverUrl);
  }

  /// Authentication
  @POST('login')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: true})
  Future<DataResponse> login(@Body() LoginRequestDTO dto);

  /// Recover
  // @POST('/v1/auth/forgotten-password')
  // @Headers(<String, dynamic>{
  //   'Content-Type': 'application/json',
  // })
  // @Extra(<String, Object>{DioClient.extraDataAutenticateKey: false})
  // Future<void> recover(@Body() RecoverRequestDTO dto);

  /// Reset
  // @POST('/v1/auth/reset')
  // @Headers(<String, dynamic>{
  //   'Content-Type': 'application/json',
  // })
  // @Extra(<String, Object>{DioClient.extraDataAutenticateKey: false})
  // Future<ResetResponseDTO> reset(@Body() ResetRequestDTO dto);

  /// Reset
  @POST('refresh-token')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: false})
  Future<LoginResponseDTO> refreshToken(@Body() RefreshRequestDTO dto);

  /// Logout
  @POST('/v1/auth/logout')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{
    DioClient.extraDataAutenticateKey: true,
    DioClient.extraDataRefreskTokenNotNeedKey: false,
  })
  Future<LoginResponseDTO> logout();

  /// registration
  /// fixme update body object
  // @POST('users')
  // @Headers(<String, dynamic>{
  //   'Content-Type': 'application/json',
  // })
  // @Extra(<String, Object>{DioClient.extraDataAutenticateKey: false})
  // Future<List<LoginResponseDTO>> register(
  //     @Body() RegisterRequestDTO dto, @Query('code') String? code);

  /// userRegotp
  // @POST('userRegotp')
  // @Headers(<String, dynamic>{
  //   'Content-Type': 'application/json',
  // })
  // @Extra(<String, Object>{DioClient.extraDataAutenticateKey: false})
  // Future<LoginResponseDTO> registerWithOtp(@Body() List<OtpRequestDTO> dto);

  /// Delete my account
  /// fixme update response
  @DELETE('users/{id}')
  @Headers(<String, dynamic>{'Content-Type': 'application/json'})
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: false})
  Future<List<LoginResponseDTO>> deleteMyAccount(
    @Path("id") String? id,
    @Query("code") String? code,
  );
}
