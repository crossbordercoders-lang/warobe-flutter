import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';

///
/// [DislikeSheetViewModel]
///
class DislikeSheetViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  DislikeSheetViewModel() {
    user = authenticationService.user;
  }

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  ///
  User? user;

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<AuthState, DislikeSheetViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
  }) {
    return ChangeNotifierProxyProvider<AuthState, DislikeSheetViewModel>(
      create: (BuildContext context) => DislikeSheetViewModel(),
      update: (_, AuthState state, DislikeSheetViewModel? previous) =>
          previous!..update(state),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  ///
  /// Provide a built ViewModel
  ///
  static DislikeSheetViewModel provide(
    BuildContext context, {
    bool listen = true,
  }) {
    return Provider.of<DislikeSheetViewModel>(context, listen: listen);
  }

  ///
  void update(AuthState state) async {
    user = state.user;
    notifyListeners();
  }

  final reasons = <Reason>[
    Reason('color', 'Didn\'t like color'),
    Reason('fit', 'Didn\'t like fit'),
    Reason('style', 'Didn\'t like style'),
    Reason('other', 'Other'),
  ];
  String? selectedReason;
  final TextEditingController notesController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  void updateReason(String? value) {
    selectedReason = value;
    notifyListeners();
  }
}

class Reason {
  final String key;
  final String value;

  Reason(this.key, this.value);
}
