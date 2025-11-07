import 'package:event_bus_plus/res/event_bus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:wardrobe_flutter/app/kernel/application.dart';
import 'package:wardrobe_flutter/app/kernel/parameters.dart';
import 'package:wardrobe_flutter/ui/screens/app.dart';

final wardrobeEventBus = EventBus();

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await Application.initialize(
    parameters: const Parameters(
      appName: 'waRobe',
      serverUrl: 'https://warobe.org/api/',
      privacyUrl: 'https://warobe.org/cgu',
      aboutUsUrl: 'https://warobe.org',
      keysUrl: '',
      environement: Environment.development,
    ),
  );

  _configEasyLoading();

  runApp(const App());
}

void _configEasyLoading() {
  EasyLoading.instance
    ..loadingStyle = EasyLoadingStyle.custom
    ..backgroundColor = Colors.white
    ..indicatorColor = Color(0xFFFDBA74)
    ..progressColor = Color(0xFFFDBA74)
    ..textColor = Colors.black
    ..maskColor = Colors.transparent
    ..maskType = EasyLoadingMaskType.none
    ..indicatorType = EasyLoadingIndicatorType.fadingCircle
    ..radius = 16.0
    ..userInteractions = false
    ..dismissOnTap = false
    ..customAnimation = FixedWidthLoadingAnimation();
}

class FixedWidthLoadingAnimation extends EasyLoadingAnimation {
  @override
  Widget buildWidget(
    Widget child,
    AnimationController controller,
    AlignmentGeometry alignment,
  ) {
    return Align(
      alignment: alignment,
      child: FadeTransition(
        opacity: controller,
        child: ScaleTransition(
          scale: controller,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final screenWidth = constraints.maxWidth;
              final dialogWidth = screenWidth * 0.7; // 70% of screen width

              return Container(
                width: dialogWidth,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: EasyLoading.instance.backgroundColor,
                  borderRadius: BorderRadius.circular(
                    EasyLoading.instance.radius,
                  ),
                ),
                child: Center(child: child),
              );
            },
          ),
        ),
      ),
    );
  }
}
