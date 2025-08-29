import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/app/kernel/application.dart';
import 'package:wardrobe_flutter/app/kernel/routing/app.router.dart';

///
/// [App]
///
/// First/main Widget
///
class App extends StatefulWidget {
  ///
  /// Constructor
  ///
  const App({super.key, this.onLaunch, this.onDispose});

  /// When app first build
  final VoidCallback? onLaunch;

  /// When app disposed
  final VoidCallback? onDispose;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final AppRouter _appRouter = injector<AppRouter>();

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: Application().providerInjection.provided(),
      child: Builder(
        builder: (BuildContext context) {
          return MaterialApp.router(
            routeInformationParser: _appRouter.defaultRouteParser(),
            routerDelegate: _appRouter.delegate(
              navigatorObservers: () => <NavigatorObserver>[],
            ),
            title: Application().parameters.appName!,
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              primaryColor: Color(0xFF0E6C93),
              colorScheme: ColorScheme.fromSeed(
                seedColor: Color(0xFF0E6C93),
                primary: Color(0xFF0E6C93),
                secondary: Colors.tealAccent,
              ),
              appBarTheme: AppBarTheme(
                backgroundColor: Color(0xFF0E6C93),
                titleTextStyle: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                iconTheme: IconThemeData(color: Colors.white),
              ),
              buttonTheme: ButtonThemeData(
                buttonColor: Color(0xFF0E6C93),
                textTheme: ButtonTextTheme.primary,
              ),
            ),
            builder: EasyLoading.init(
              builder: (context, child) {
                return MediaQuery(
                  data: MediaQuery.of(
                    context,
                  ).copyWith(textScaler: const TextScaler.linear(1.0)),
                  child: child!,
                );
              },
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    widget.onDispose?.call();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  void _initialize() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      widget.onLaunch?.call();
      // NotificationService.injected().requestPermissions();
    });
  }
}

enum IntroScreenType { defaultConfig, customConfig, customLayout }
