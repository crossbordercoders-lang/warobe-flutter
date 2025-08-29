import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/item.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/categories.endpoint.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';

///
/// [WardrobeViewModel]
///
class WardrobeViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  WardrobeViewModel() {
    user = authenticationService.user;
  }

  final CategoriesEndpoint _categoriesEndpoint = CategoriesEndpoint();

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  ///
  User? user;

  String appVersion = '';

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<AuthState, WardrobeViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
  }) {
    return ChangeNotifierProxyProvider<AuthState, WardrobeViewModel>(
      create: (BuildContext context) => WardrobeViewModel()..getCategories(),
      update: (_, AuthState state, WardrobeViewModel? previous) =>
          previous!..update(state),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  ///
  /// Provide a built ViewModel
  ///
  static WardrobeViewModel provide(BuildContext context, {bool listen = true}) {
    return Provider.of<WardrobeViewModel>(context, listen: listen);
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

  List<Item> categories = <Item>[];

  void getCategories() async {
    toggleBlocking(block: true, notify: true);
    try {
      final response = await _categoriesEndpoint.categories();
      categories = response.manyData(Item.fromJson) ?? [];
    } on DioException catch (e) {
    } catch (e) {
    } finally {
      toggleBlocking(block: false, notify: true);
    }
  }
}
