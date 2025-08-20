import 'dart:typed_data';

import 'package:dio/dio.dart' show Dio, Options, RequestOptions, ResponseType;
import 'package:retrofit/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/app/kernel/application.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dio/dio.client.dart';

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
  @PATCH(
    'v2.0/{env_id}/Production/api/ML/app1/v2.0/companies%28{company_id}%29/salesML%28{id}%29/DeliveryPic',
  )
  @Headers(<String, dynamic>{
    'Content-Type':
        'application/json;odata.metadata=minimal;odata.streaming=true;IEEE754Compatible=false',
  })
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: true})
  Future<dynamic> patchImage(
    @Path('id') String? id,
    @Header('If-Match') String? ifMatch,
    @Body() Uint8List dto,
    @Path('env_id') String? envId,
    @Path('company_id') String? companyId,
  );

  /// Authentication
  @PATCH(
    'v2.0/{env_id}/Production/api/ML/app1/v2.0/companies%28{company_id}%29/salesML%28{id}%29/Signature',
  )
  @Headers(<String, dynamic>{
    'Content-Type':
        'application/json;odata.metadata=minimal;odata.streaming=true;IEEE754Compatible=false',
  })
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: true})
  Future<dynamic> patchSignature(
    @Path('id') String? id,
    @Header('If-Match') String? ifMatch,
    @Body() Uint8List dto,
    @Path('env_id') String? envId,
    @Path('company_id') String? companyId,
  );
}
