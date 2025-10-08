import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:provider/provider.dart';
import 'package:upgrader/upgrader.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/app/kernel/application.dart';
import 'package:wardrobe_flutter/app/kernel/routing/app.router.dart';
import 'package:wardrobe_flutter/core/consts/app.screen.codes.dart';
import 'package:wardrobe_flutter/core/services/injected/http_interceptor.service.dart';
import 'package:wardrobe_flutter/ui/screens/wrapper/global.wrapper.dart';

///
class App extends StatefulWidget {
  const App({super.key, this.onLaunch, this.onDispose});

  final VoidCallback? onLaunch;
  final VoidCallback? onDispose;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final AppRouter _appRouter = injector<AppRouter>();

  // Notifier to track current route
  final ValueNotifier<String> currentRouteNotifier = ValueNotifier('');

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  void _initialize() {
    injector<HttpInterceptorService>().startListening();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      widget.onLaunch?.call();
      FlutterNativeSplash.remove();
    });

    // Listen to route changes
    currentRouteNotifier.addListener(_updateTextNotifier);
  }

  void _updateTextNotifier() {
    final routeName = currentRouteNotifier.value;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // OnBoarding Screen with tabs
      if (routeName.contains('/onboard')) {
      }
      // Authentication screens
      else if (routeName.contains('/login')) {
        FloatingTextController.textNotifier.value = AppScreenCodes.acc001;
      } else if (routeName.contains('/signup')) {
        FloatingTextController.textNotifier.value = AppScreenCodes.acc005;
      } else if (routeName.contains('/otp-screen')) {
        FloatingTextController.textNotifier.value = AppScreenCodes.acc009;
      } else if (routeName.contains('/forgot-password')) {
        FloatingTextController.textNotifier.value = AppScreenCodes.acc003;
      }
      // Main / Root screens
      else if (routeName.contains('/main')) {
        FloatingTextController.textNotifier.value = AppScreenCodes.hme001;
      }
      // Outfit screens
      else if (routeName.contains('/image-chooser')) {
        FloatingTextController.textNotifier.value = AppScreenCodes.out001;
      } else if (routeName.contains('/outfit-result')) {
        FloatingTextController.textNotifier.value = AppScreenCodes.out006;
      } else if (routeName.contains('/outfit-detail')) {
        FloatingTextController.textNotifier.value = AppScreenCodes.out009;
      } else if (routeName.contains('/my-outfits')) {
        FloatingTextController.textNotifier.value = AppScreenCodes.out013;
      }
      // Wardrobe / Closet screens
      else if (routeName.contains('/my-items')) {
        FloatingTextController.textNotifier.value =
            AppScreenCodes.itm009; // profile
      } else if (routeName.contains('/add-wardrobe-item')) {
        FloatingTextController.textNotifier.value = AppScreenCodes.itm002;
      } else if (routeName.contains('/closet-detail-screen')) {
        FloatingTextController.textNotifier.value = AppScreenCodes.clo005;
      } else if (routeName.contains('/create-closet')) {
        FloatingTextController.textNotifier.value = AppScreenCodes.clo003;
      }
      // Profile
      else if (routeName.contains('/mycredits-screen')) {
        FloatingTextController.textNotifier.value = AppScreenCodes.pro016;
      } else if (routeName.contains('/edit-profile')) {
        FloatingTextController.textNotifier.value = AppScreenCodes.pro011;
      } else if (routeName.contains('/purchase')) {
        FloatingTextController.textNotifier.value = AppScreenCodes.pro018;
      }
      // Webview & Contact
      else if (routeName.contains('/webview')) {
        FloatingTextController.textNotifier.value = AppScreenCodes.pro006;
      } else if (routeName.contains('/contact-us')) {
        FloatingTextController.textNotifier.value = AppScreenCodes.pro008;
      }
      // Default fallback
      else {
        FloatingTextController.textNotifier.value = AppScreenCodes.onb001;
      }

      debugPrint(
        'Route: $routeName → FloatingTextController: ${FloatingTextController.textNotifier.value}',
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: Application().providerInjection.provided(),
      child: Builder(
        builder: (BuildContext context) {
          return MaterialApp.router(
            routeInformationParser: _appRouter.defaultRouteParser(),
            routerDelegate: _appRouter.delegate(
              navigatorObservers: () => [
                RouteObserverNotifier(currentRouteNotifier),
              ],
            ),
            title: Application().parameters.appName ?? 'waRobe',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              primaryColor: const Color(0xFF0E6C93),
              fontFamily: "PlaywriteUSModern",
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF0E6C93),
                primary: const Color(0xFF0E6C93),
                secondary: Colors.tealAccent,
              ),
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFF0E6C93),
                titleTextStyle: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                iconTheme: IconThemeData(color: Colors.black87),
              ),
              buttonTheme: const ButtonThemeData(
                buttonColor: Color(0xFF0E6C93),
                textTheme: ButtonTextTheme.primary,
              ),
              dialogTheme: DialogThemeData(
                backgroundColor: Colors.white,
                titleTextStyle: TextStyle(
                  fontFamily: "PlaywriteUSModern",
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF171511),
                ),
                contentTextStyle: TextStyle(
                  fontFamily: "PlaywriteUSModern",
                  fontSize: 16,
                  color: Color(0xFF171511),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                ),
              ),
              textButtonTheme: TextButtonThemeData(
                style: TextButton.styleFrom(
                  textStyle: const TextStyle(
                    fontFamily: "PlaywriteUSModern",
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  foregroundColor: const Color(0xFF0E6C93),
                ),
              ),
            ),
            builder: (context, child) {
              return UpgradeAlert(
                dialogStyle: UpgradeDialogStyle.material,
                upgrader: Upgrader(
                  durationUntilAlertAgain: const Duration(days: 1),
                ),
                cupertinoButtonTextStyle: const TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontFamily: "PlaywriteUSModern",
                ),
                navigatorKey: _appRouter.navigatorKey,
                showIgnore: false,
                child: EasyLoading.init()(
                  context,
                  MediaQuery(
                    data: MediaQuery.of(
                      context,
                    ).copyWith(textScaler: const TextScaler.linear(1.0)),
                    child: GlobalWrapper(child: child!),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    currentRouteNotifier.removeListener(_updateTextNotifier);
    widget.onDispose?.call();
    super.dispose();
  }
}

/// Custom NavigatorObserver to track route changes
class RouteObserverNotifier extends NavigatorObserver {
  final ValueNotifier<String> routeNotifier;

  RouteObserverNotifier(this.routeNotifier);

  final AppRouter _appRouter = injector<AppRouter>();

  @override
  void didPush(Route route, Route? previousRoute) {
    super.didPush(route, previousRoute);
    _updateRoute(route);
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    super.didPop(route, previousRoute);
    if (previousRoute != null) {
      _updateRoute(previousRoute);
    }
  }

  void _updateRoute(Route route) {
    final topRoute = _appRouter.topRoute; // top route in the stack
    final path = topRoute.path;
    routeNotifier.value = path;
    debugPrint('Current route path: $path');
  }
}
