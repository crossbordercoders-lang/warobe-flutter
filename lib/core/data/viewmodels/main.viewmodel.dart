import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/app/kernel/routing/app.router.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/outfit.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/user.endpoint.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';

///
/// [MainViewModel]
///
class MainViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  MainViewModel() {
    user = authenticationService.user;
  }

  UserEndpoint userEndpoint = UserEndpoint();

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  // NotificationService notificationService = NotificationService.injected();

  ///
  User? user;

  final titles = const <String>['Dashboard'];

  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  void setIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<AuthState, MainViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
  }) {
    return ChangeNotifierProxyProvider<AuthState, MainViewModel>(
      create: (BuildContext context) => MainViewModel()..getPackageInfo(),
      update: (_, AuthState state, MainViewModel? previous) =>
          previous!..update(state),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  ///
  /// Provide a built ViewModel
  ///
  static MainViewModel provide(BuildContext context, {bool listen = true}) {
    return Provider.of<MainViewModel>(context, listen: listen);
  }

  ///
  void update(AuthState state) {
    user = state.user;
    notifyListeners();
  }

  final GlobalKey<ScaffoldMessengerState> scaffoldKey =
      GlobalKey<ScaffoldMessengerState>();

  Future<void> showSnack(String text, BuildContext context) async {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> getPackageInfo() async {
    _packageInfo = await PackageInfo.fromPlatform();
    notifyListeners();
  }

  PackageInfo? _packageInfo;

  PackageInfo? get packageInfo => _packageInfo;

  bool? refresh;

  void openProfile(BuildContext context) {
    AutoRouter.of(context).push(ProfileRoute());
  }

  void navigateToAddExpense(BuildContext context) {
    AutoRouter.of(context).push(AddExpenseRoute());
  }

  void navigateToOutfitCombination(BuildContext context) async {
    // TODO choose outfit name / create one
    dynamic result = await NavigationHelper.navigateToCreateOutfit(context);

    if (result != null && result is Outfit) {
      NavigationHelper.navigateToOutfit(context, result);
    }
  }
}
