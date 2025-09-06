import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/closet.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/error.response.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';
import 'package:wardrobe_flutter/core/services/ui/dialog.service.dart';

///
/// [ClosetDetailViewModel]
///
class ClosetDetailViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  ClosetDetailViewModel({required this.closet}) {
    user = authenticationService.user;
  }

  final ClosetEndpoint _closetEndpoint = ClosetEndpoint();

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  ///
  User? user;

  ScrollController scrollController = ScrollController();

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<AuthState, ClosetDetailViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
    required Closet closet,
  }) {
    return ChangeNotifierProxyProvider<AuthState, ClosetDetailViewModel>(
      create: (BuildContext context) =>
          ClosetDetailViewModel(closet: closet)..getCloset(context),
      update: (_, AuthState state, ClosetDetailViewModel? previous) =>
          previous!..update(state),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  ///
  /// Provide a built ViewModel
  ///
  static ClosetDetailViewModel provide(
    BuildContext context, {
    bool listen = true,
  }) {
    return Provider.of<ClosetDetailViewModel>(context, listen: listen);
  }

  ///
  void update(AuthState state) {
    user = state.user;
    notifyListeners();
  }

  late Closet closet;

  var loading = false;

  void getCloset(BuildContext context) async {
    if (closet.id == null) return;

    loading = true;
    toggleBlocking(block: true, notify: true);
    try {
      final response = await _closetEndpoint.getCloset(closet.id!);
      closet = response.data(Closet.fromJson)!;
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
}
