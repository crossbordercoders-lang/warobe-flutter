import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';

///
/// [ProfileViewModel]
///
class ProfileViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  ProfileViewModel() {
    user = authenticationService.user;
  }

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  ///
  User? user;

  String appVersion = '';

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<AuthState, ProfileViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
  }) {
    return ChangeNotifierProxyProvider<AuthState, ProfileViewModel>(
      create: (BuildContext context) => ProfileViewModel(),
      update: (_, AuthState state, ProfileViewModel? previous) =>
          previous!..update(state),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  ///
  /// Provide a built ViewModel
  ///
  static ProfileViewModel provide(BuildContext context, {bool listen = true}) {
    return Provider.of<ProfileViewModel>(context, listen: listen);
  }

  ///
  void update(AuthState state) async {
    user = state.user;

    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    appVersion = '${packageInfo.version} (${packageInfo.buildNumber})';

    notifyListeners();
  }

  final GlobalKey<ScaffoldMessengerState> scaffoldKey =
      GlobalKey<ScaffoldMessengerState>();

  void handleLogout(BuildContext context) async {
    await AuthenticationService.injected().logout(context, (p0) {
      if (p0) NavigationHelper.navigateToLogin(context);
    });
  }

  void navigateToEditProfile(BuildContext context) {
    NavigationHelper.navigateToEditProfile(context);
  }

  void navigateToMyItems(BuildContext context) {
    NavigationHelper.navigateToMyItems(context);
  }

  void navigateToMyOutfits(BuildContext context) {
    NavigationHelper.navigateToMyOutfits(context);
  }

  void navigateToMyCredits(BuildContext context) {
    NavigationHelper.navigateToMyCredits(context);
  }

  void navigateToWebView(BuildContext context, String? url) {
    NavigationHelper.navigateToWebView(context, url);
  }

  void navigateToContactUs(BuildContext context) {
    NavigationHelper.navigateToContactUs(context);
  }
}
