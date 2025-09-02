import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/item/add.item.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';

///
/// [AddItemViewModel]
///
class AddItemViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  AddItemViewModel() {
    user = authenticationService.user;
  }

  final AddItemViewModel _addItemViewModel = AddItemViewModel();

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  ///
  User? user;

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<AuthState, AddItemViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
  }) {
    return ChangeNotifierProxyProvider<AuthState, AddItemViewModel>(
      create: (BuildContext context) => AddItemViewModel()..init(context),
      update: (_, AuthState state, AddItemViewModel? previous) =>
          previous!..update(state),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  ///
  /// Provide a built ViewModel
  ///
  static AddItemViewModel provide(BuildContext context, {bool listen = true}) {
    return Provider.of<AddItemViewModel>(context, listen: listen);
  }

  ///
  void update(AuthState state) async {
    user = state.user;
    notifyListeners();
  }

  List<AddItem> items = <AddItem>[];

  init(BuildContext context) {}
}
