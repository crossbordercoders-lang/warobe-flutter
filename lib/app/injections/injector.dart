import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:wardrobe_flutter/app/injections/injector.config.dart';

///
/// [GetIt] instance
///
final GetIt injector = GetIt.instance;

///
/// Setup injector
///
@injectableInit
Future<GetIt> initializeInjections(String environment) async =>
    injector.init(environment: environment, environmentFilter: null);
