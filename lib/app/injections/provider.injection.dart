import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/data/states/connectivity.state.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';
import 'package:wardrobe_flutter/core/services/injected/connectivity.service.dart';

///
/// [ProviderInjection]
///
class ProviderInjection {
  ///
  /// Constructor
  ///
  ProviderInjection();

  ///
  /// Initialize this injection
  ///
  Future<void> initialize() async {}

  ///
  /// Get all provided class
  ///
  List<SingleChildWidget> provided() {
    return <SingleChildWidget>[
      ChangeNotifierProvider<AuthState>.value(
        value: injector<AuthenticationService>().authState,
      ),
      // ChangeNotifierProvider<CurrentThemeMode>.value(
      //   value: ThemeService.injected().currentThemeMode,
      // ),
      ChangeNotifierProvider<ConnectivityState>.value(
        value: injector<ConnectivityService>().connectivityState,
      ),
    ];
  }
}
