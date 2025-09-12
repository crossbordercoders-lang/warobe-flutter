import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/storage.interface.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';
import 'package:wardrobe_flutter/ui/screens/splash/sub/splash.wardrobe.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/dot.background.painter.dart';

@RoutePage()
class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  final StorageInterface _localStorage = injector<StorageInterface>();
  final AuthenticationService _authenticationService =
      injector<AuthenticationService>();

  @override
  void initState() {
    super.initState();

    init();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomPaint(
        painter: DotBackgroundPainter(),
        child: Center(
          // child: Lottie.asset(
          //   'assets/lottie/fitting.json',
          //   fit: BoxFit.contain,
          //   repeat: true,
          // ),
          child: WardrobeSplash(),
        ),
      ),
    );
  }

  void init() async {
    bool isTutorialVisited =
        await _localStorage.retrieveBool('isTutorialVisited') ?? false;

    // Add delay before redirecting
    Future.delayed(const Duration(seconds: 2, milliseconds: 100), () async {
      if (mounted) {
        if (isTutorialVisited) {
          if (_authenticationService.authenticated) {
            if (_authenticationService.user?.isPhoneVerified == true) {
              NavigationHelper.navigateToHome(context);
            } else if (_authenticationService.user?.isPhoneVerified == false) {
              if (context.mounted) {
                NavigationHelper.navigateToOTOOnly(context, false);
              }
            } else {
              if (context.mounted) {
                NavigationHelper.navigateToLogin(context);
              }
            }
          } else {
            NavigationHelper.navigateToLogin(context);
          }
        } else {
          NavigationHelper.navigateToOnBoarding(context);
        }
      }
    });
  }
}
