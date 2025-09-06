import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';
import 'package:wardrobe_flutter/core/data/models/outfit.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/closet.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/outfit.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/user.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/error.response.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/main.viewmodel.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';
import 'package:wardrobe_flutter/core/services/ui/dialog.service.dart';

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
  final OutfitEndpoint _outfitEndpoint = OutfitEndpoint();
  final ClosetEndpoint _closetEndpoint = ClosetEndpoint();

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
      create: (BuildContext context) => HomeViewModel()..getHome(context),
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

  List<Outfit> outfits = <Outfit>[];
  List<Closet> closets = <Closet>[];

  bool loading = false;

  void getHome(BuildContext context) async {
    loading = true;
    toggleBlocking(block: true, notify: true);

    try {
      // Use Future.wait to run all API calls in parallel
      final results = await Future.wait([
        _outfitEndpoint.getOutfits(page: 1, perPage: 4),
        _closetEndpoint.getClosets(page: 1, perPage: 3),
      ]);

      outfits = results[0].manyData(Outfit.fromJson) ?? [];
      closets = results[1].manyData(Closet.fromJson) ?? [];
    } on DioException catch (e) {
      if (context.mounted && e is ErrorResponse) {
        DialogService.of(
          context,
        ).showError(e.handleErrorResponse() ?? e.message.toString());
      }
    } finally {
      loading = false;
      toggleBlocking(block: false, notify: true);
    }
  }

  void navigateToClosetDetail(BuildContext context, Closet closet) {
    NavigationHelper.navigateToClosetDetail(context, closet);
  }
}
