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

  void showImage(BuildContext context) {
    if (user?.avatar == null) return;
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierLabel: "ImagePopup",
      barrierColor: Colors.black54,
      transitionDuration: Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) {
        return Center(
          child: Dialog(
            backgroundColor: Colors.transparent,
            insetPadding: EdgeInsets.all(0),
            child: Stack(
              children: [
                Center(
                  child: InteractiveViewer(
                    child: Image.network(
                      user!.avatar!,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          Icons.person_outlined,
                          size: 100,
                          color: Colors.grey[700],
                        );
                      },
                    ),
                  ),
                ),
                Positioned(
                  top: 40,
                  right: 20,
                  child: IconButton(
                    icon: Icon(Icons.close, color: Colors.white, size: 30),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
              ],
            ),
          ),
        );
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return FadeTransition(
          opacity: anim1,
          child: ScaleTransition(
            scale: CurvedAnimation(parent: anim1, curve: Curves.easeOutBack),
            child: child,
          ),
        );
      },
    );
  }
}
