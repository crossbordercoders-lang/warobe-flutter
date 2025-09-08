import 'package:event_bus_plus/res/event_bus.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/app/kernel/application.dart';
import 'package:wardrobe_flutter/app/kernel/parameters.dart';
import 'package:wardrobe_flutter/ui/screens/app.dart';

final wardrobeEventBus = EventBus();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Application.initialize(
    parameters: const Parameters(
      appName: 'Bref Wardrobe',
      serverUrl: 'https://warobe.org/api/',
      tokenUrl: '',
      keysUrl: '',
      environement: Environment.development,
    ),
  );

  runApp(const App());
}
