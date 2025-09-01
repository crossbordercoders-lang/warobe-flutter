import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/outfit.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/outfit.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/error.response.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';
import 'package:wardrobe_flutter/core/services/ui/dialog.service.dart';

///
/// [OutfitListViewModel]
///
class OutfitListViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  OutfitListViewModel() {
    user = authenticationService.user;
  }

  final OutfitEndpoint _outfitEndpoint = OutfitEndpoint();

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  ///
  User? user;

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<AuthState, OutfitListViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
  }) {
    return ChangeNotifierProxyProvider<AuthState, OutfitListViewModel>(
      create: (BuildContext context) =>
          OutfitListViewModel()..getOutfits(context),
      update: (_, AuthState state, OutfitListViewModel? previous) =>
          previous!..update(state),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  ///
  /// Provide a built ViewModel
  ///
  static OutfitListViewModel provide(
    BuildContext context, {
    bool listen = true,
  }) {
    return Provider.of<OutfitListViewModel>(context, listen: listen);
  }

  ///
  void update(AuthState state) async {
    user = state.user;
    notifyListeners();
  }

  final GlobalKey<ScaffoldMessengerState> scaffoldKey =
      GlobalKey<ScaffoldMessengerState>();

  void handleLogout(BuildContext context) async {
    await AuthenticationService.injected().logout(context, (p0) {
      if (p0) NavigationHelper.navigateToLogin(context);
    });
  }

  List<Outfit> outfits = <Outfit>[];

  void getOutfits(BuildContext context) async {
    toggleBlocking(block: true, notify: true);
    try {
      final response = await _outfitEndpoint.getOutfits();
      outfits = response.manyData(Outfit.fromJson) ?? [];
    } on DioException catch (e) {
      if (context.mounted && e is ErrorResponse) {
        DialogService.of(
          context,
        ).showError(e.handleErrorResponse() ?? e.message.toString());
      }
    } catch (e) {
    } finally {
      toggleBlocking(block: false, notify: true);
    }
  }
}
