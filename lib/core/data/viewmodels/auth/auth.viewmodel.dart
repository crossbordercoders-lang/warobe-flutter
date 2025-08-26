// ignore_for_file: public_member_api_docs

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:intl_mobile_field/countries.dart';
import 'package:intl_mobile_field/mobile_number.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/setup.model.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/auth.endpoint.dart';
import 'package:wardrobe_flutter/core/data/states/connectivity.state.dart';
import 'package:wardrobe_flutter/core/services/helpers/validator.helper.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';
import 'package:wardrobe_flutter/core/services/ui/dialog.service.dart';

///
/// [AuthViewModel]
///
class AuthViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  AuthViewModel(this.authEndpoint);

  AuthEndpoint? authEndpoint;
  Setup? setupApi;

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<ConnectivityState, AuthViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
  }) {
    return ChangeNotifierProxyProvider<ConnectivityState, AuthViewModel>(
      create: (BuildContext context) =>
          AuthViewModel(AuthEndpoint())..init(context),
      update: (context, value, previous) =>
          previous!..updateConnectivityState(context, value),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  ///
  /// Provide a built ViewModel
  ///
  static AuthViewModel provide(BuildContext context, {bool listen = true}) {
    return Provider.of<AuthViewModel>(context, listen: listen);
  }

  final TextEditingController userIdController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool _obscureText = true;

  bool get obscureText => _obscureText;

  void handleLogin(BuildContext context) async {
    if (!isConnected) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please check your internet connection')),
      );
    } else {
      // if (setupApi != null) {
      String message = "";
      ValidatorState validVehicle = ValidatorHelper.validateRequired(
        userIdController.text,
      );
      if (validVehicle.isNotValid) {
        message += validVehicle.message.toString();
      }
      if (validVehicle.isValid) {
        FocusScope.of(context).unfocus();
        await authenticationService.authenticate(
          context,
          '${country?.code ?? ''}${userIdController.text}',
          passwordController.text,
        );
      } else {
        DialogService.of(context).showError(message);
      }
      // } else {
      //   DialogService.of(
      //     context,
      //   ).showError('Kindly setup your environment for further process');
      // }
    }
  }

  void init(BuildContext context) async {
    setupApi = await authenticationService.authDAO.getSetup();
    notifyListeners();
  }

  bool isConnected = false;

  void updateConnectivityState(BuildContext context, ConnectivityState value) {
    isConnected = value.isConnected;
    notifyListeners();
  }

  void updateVisibility(bool visibility) {
    _obscureText = visibility;
    notifyListeners();
  }

  Country? country;

  void selectedCountry(Country value) {
    country = value;
    notifyListeners();
  }

  void completeMobile(MobileNumber mobile) {
    country ??= Country(
      name: '',
      flag: '',
      code: mobile.countryCode,
      dialCode: mobile.countryISOCode,
      nameTranslations: <String, String>{},
      minLength: 0,
      maxLength: 0,
    );
    log(mobile.completeNumber);
    notifyListeners();
  }
}
