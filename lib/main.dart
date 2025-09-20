import 'package:event_bus_plus/res/event_bus.dart';
import 'package:flutter/material.dart';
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
      appName: 'Bref Wardrobe',
      serverUrl: 'https://warobe.org/api/',
      privacyUrl: 'https://warobe.org/cgu',
      aboutUsUrl: 'https://warobe.org',
      keysUrl: '',
      environement: Environment.development,
    ),
  );

  runApp(const App());
}
