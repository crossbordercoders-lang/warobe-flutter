import 'dart:async';

import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/app/injections/provider.injection.dart';
import 'package:wardrobe_flutter/app/kernel/parameters.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';
import 'package:wardrobe_flutter/core/services/injected/connectivity.service.dart';
///
/// [Application]
///
class Application {
  static Application? _instance;

  ///
  /// [Parameters]
  ///
  final Parameters parameters;

  ///
  /// [ProviderInjection]
  ///
  late ProviderInjection providerInjection;

  ///
  /// [Application] factory constructor
  ///
  factory Application() {
    if (Application._instance == null) {
      throw DeferredLoadException(
          '''You are trying to access to the Application instance before it was initialized.''');
    }
    return Application._instance!;
  }

  Application._({required this.parameters});

  ///
  /// Check if it's debug
  /// So either developement or test
  ///
  bool get isDebug => parameters.isDebug;

  Future<void> _initialize() async {
    // await Firebase.initializeApp();
    // FirebaseMessaging.onBackgroundMessage(
    //     NotificationService.handleBackgroundMessage);

    // await CrashReporter.instance.initialize();
    await initializeInjections(parameters.env);
    await _initializeServices();
    providerInjection = ProviderInjection();
    await providerInjection.initialize();
  }

  Future<void> _initializeServices() async {
    await AuthenticationService.injected().initialize();
    // await CrashlyticsService.injected().initialize();
    // await ThemeService.injected().initialize();
    await ConnectivityService.injected().initialize();
    // await FCMTopicsService.injected().subscribeFirstLaunch();
  }

  ///
  /// Initialize the application
  ///
  static Future<void> initialize({required Parameters parameters}) async {
    if (Application._instance != null) return;

    Application._instance = Application._(parameters: parameters);
    await Application._instance!._initialize();
  }
}
