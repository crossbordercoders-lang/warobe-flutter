// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;
import 'package:wardrobe_flutter/app/injections/injector_module.dart' as _i325;
import 'package:wardrobe_flutter/app/kernel/routing/app.router.dart' as _i227;
import 'package:wardrobe_flutter/core/basics/abstracts/storage.interface.dart'
    as _i151;
import 'package:wardrobe_flutter/core/data/resources/http/dio/dio.client.dart'
    as _i777;
import 'package:wardrobe_flutter/core/data/resources/http/dio/interceptors/interceptor_manager.dart'
    as _i661;
import 'package:wardrobe_flutter/core/data/resources/storage/dao/auth.dao.dart'
    as _i123;
import 'package:wardrobe_flutter/core/data/resources/storage/dao/user.dao.dart'
    as _i510;
import 'package:wardrobe_flutter/core/data/resources/storage/local.storage.dart'
    as _i147;
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart'
    as _i621;
import 'package:wardrobe_flutter/core/services/injected/connectivity.service.dart'
    as _i1008;
import 'package:wardrobe_flutter/core/services/injected/http_interceptor.service.dart'
    as _i770;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final injectorModule = _$InjectorModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => injectorModule.sharedPreferences,
      preResolve: true,
    );
    gh.singleton<_i227.AppRouter>(() => injectorModule.appRouter);
    gh.singleton<_i777.DioClient>(() => _i777.DioClient());
    gh.singleton<_i1008.ConnectivityService>(
      () => _i1008.ConnectivityService(),
      dispose: (i) => i.dispose(),
    );
    gh.singleton<_i151.StorageInterface>(
      () => _i147.LocalStorage(gh<_i460.SharedPreferences>()),
    );
    gh.singleton<_i510.UserDAO>(
      () => _i510.UserDAO(gh<_i151.StorageInterface>()),
    );
    gh.singleton<_i123.AuthDAO>(
      () => _i123.AuthDAO(gh<_i151.StorageInterface>(), gh<_i510.UserDAO>()),
    );
    gh.singleton<_i621.AuthenticationService>(
      () => _i621.AuthenticationService(gh<_i123.AuthDAO>()),
    );
    gh.singleton<_i661.InterceptorManager>(
      () => _i661.InterceptorManager(
        dioClient: gh<_i777.DioClient>(),
        authDAO: gh<_i123.AuthDAO>(),
      ),
    );
    gh.singleton<_i770.HttpInterceptorService>(
      () => _i770.HttpInterceptorService(gh<_i661.InterceptorManager>()),
    );
    return this;
  }
}

class _$InjectorModule extends _i325.InjectorModule {}
