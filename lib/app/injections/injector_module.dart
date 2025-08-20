import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wardrobe_flutter/app/kernel/routing/app.router.dart';

///
/// [locatorModule]
///
@module
abstract class InjectorModule {
  @preResolve
  Future<SharedPreferences> get sharedPreferences =>
      SharedPreferences.getInstance();

  @singleton
  AppRouter get appRouter => AppRouter();
}
