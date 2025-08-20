import 'package:dio/dio.dart';
import 'package:retrofit/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/app/kernel/application.dart';
import 'package:wardrobe_flutter/core/data/models/expense_model.dart';
import 'package:wardrobe_flutter/core/data/models/expenses.dart';
import 'package:wardrobe_flutter/core/data/models/expid.model.dart';
import 'package:wardrobe_flutter/core/data/models/master.model.dart';
import 'package:wardrobe_flutter/core/data/models/status.model.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dio/dio.client.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/exp.dto.dart';

part 'smart.office.endpoint.g.dart';

/// [SmartOfficeEndpoint]
/// Just an example class to show how to use it
@RestApi(parser: Parser.JsonSerializable)
abstract class SmartOfficeEndpoint {
  /// Factory to create an instance
  factory SmartOfficeEndpoint() {
    final DioClient dio = injector<DioClient>();
    return _SmartOfficeEndpoint(
      dio,
      baseUrl: Application().parameters.serverUrl,
    );
  }

  /// getSmartOfficeMaster
  @GET('getMasters')
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: false})
  Future<ExpMaster> getSmartOfficeMaster();

  /// getSmartOfficeMaster
  @GET('getExpList/{id}')
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: false})
  Future<List<ExpId>> getExpListByUser(@Path('id') String id);

  /// getSmartOfficeMaster
  @POST('expdata')
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: false})
  Future<List<Status>> postExpense(@Body() List<Expense> expense);

  /// getSmartOfficeMaster
  @POST('getUsrExp')
  @Extra(<String, Object>{DioClient.extraDataAutenticateKey: false})
  Future<List<Expenses>> userExpenses(@Body() List<ExpRequestDTO> dto);
}
