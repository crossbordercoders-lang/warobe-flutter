// ignore_for_file: public_member_api_docs

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/setup.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/setup.endpoint.dart';
import 'package:wardrobe_flutter/core/data/states/connectivity.state.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';

///
/// [SetupViewModel]
///
class SetupViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  SetupViewModel(this.setupEndpoint);

  SetupEndpoint? setupEndpoint;

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<ConnectivityState, SetupViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
  }) {
    return ChangeNotifierProxyProvider<ConnectivityState, SetupViewModel>(
      create: (BuildContext context) => SetupViewModel(SetupEndpoint()),
      update:
          (context, value, previous) =>
              previous!..updateConnectivityState(context, value),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  ///
  /// Provide a built ViewModel
  ///
  static SetupViewModel provide(BuildContext context, {bool listen = true}) {
    return Provider.of<SetupViewModel>(context, listen: listen);
  }

  final TextEditingController key1Controller = TextEditingController();
  final TextEditingController key2Controller = TextEditingController();
  final TextEditingController key3Controller = TextEditingController();

  void fetchSetupKeys(BuildContext context) async {
    if (!isConnected) {
      EasyLoading.showInfo('Please check your internet connection');
    } else {
      if (key1Controller.text.isNotEmpty &&
          key2Controller.text.isNotEmpty &&
          key3Controller.text.isNotEmpty) {
        try {
          toggleBlocking(notify: true, block: true);
          FocusScope.of(context).unfocus();

          EasyLoading.show(status: 'Setting up keys...', dismissOnTap: true);

          SetupDTO dto = SetupDTO();
          dto.key1 = key1Controller.text;
          dto.key2 = key2Controller.text;
          dto.key3 = key3Controller.text;

          final list = List.filled(1, dto, growable: false);
          final response = await setupEndpoint?.getSetUpKeys(list);

          if (response?.isNotEmpty == true) {
            final data = response!.first;
            if (data.soExpUrl?.isEmpty == true) {
              EasyLoading.showError(
                'Wrong keys entered, please enter valid keys',
              );
            } else {
              await authenticationService.saveSetup(response.first);
              // await authenticationService.getAccessToken();

              EasyLoading.showSuccess('Setup successfully...');
              if (context.mounted) {
                NavigationHelper.navigateToLogin(context);
              }
            }
          } else {
            EasyLoading.showError(
              'Wrong keys entered, please enter valid keys',
            );
          }
        } catch (e) {
          if (kDebugMode) {
            print(e);
          }
          EasyLoading.showError('Error $e');
        } finally {
          toggleBlocking(notify: true, block: false);
        }
      } else {
        EasyLoading.showError('Please fill all the fields');
      }
    }
  }

  bool isConnected = false;

  void updateConnectivityState(BuildContext context, ConnectivityState value) {
    isConnected = value.isConnected;
    notifyListeners();
  }
}
