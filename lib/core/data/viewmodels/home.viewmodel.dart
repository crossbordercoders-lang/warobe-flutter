import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/user.endpoint.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/main.viewmodel.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';

///
/// [HomeViewModel]
///
class HomeViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  HomeViewModel() {
    user = authenticationService.user;
  }

  UserEndpoint userEndpoint = UserEndpoint();

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  ///
  User? user;

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<MainViewModel, HomeViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
  }) {
    return ChangeNotifierProxyProvider<MainViewModel, HomeViewModel>(
      create: (BuildContext context) => HomeViewModel(),
      update: (_, MainViewModel state, HomeViewModel? previous) =>
          previous!..update(state),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  ///
  /// Provide a built ViewModel
  ///
  static HomeViewModel provide(BuildContext context, {bool listen = true}) {
    return Provider.of<HomeViewModel>(context, listen: listen);
  }

  ///
  void update(MainViewModel state) {
    user = state.user;
    notifyListeners();
  }

  final GlobalKey<ScaffoldMessengerState> scaffoldKey =
      GlobalKey<ScaffoldMessengerState>();
}
