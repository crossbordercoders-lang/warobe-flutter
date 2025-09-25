// ignore_for_file: public_member_api_docs

import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/auth.endpoint.dart';
import 'package:wardrobe_flutter/core/data/states/connectivity.state.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';

///
/// [AuthViewModel]
///
class AuthViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  AuthViewModel(this.authEndpoint);

  AuthEndpoint? authEndpoint;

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
      create: (BuildContext context) => AuthViewModel(AuthEndpoint()),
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

  final formKey = GlobalKey<FormState>();

  void handleLogin(BuildContext context) async {
    if (!isConnected) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please check your internet connection')),
      );
    } else {
      if (formKey.currentState!.validate()) {
        FocusScope.of(context).unfocus();
        await authenticationService.authenticate(
          context,
          '+${initialNumber.countryCode}${initialNumber.nsn}',
          passwordController.text,
        );
      }
    }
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

  IsoCode getCurrentIsoCode() {
    final localeCode = ui.PlatformDispatcher.instance.locale.countryCode;

    if (localeCode == null) return IsoCode.US; // fallback

    return IsoCode.values.firstWhere(
      (e) => e.name.toUpperCase() == localeCode,
      orElse: () => IsoCode.US,
    );
  }

  late PhoneNumber initialNumber = PhoneNumber(
    isoCode: getCurrentIsoCode(),
    nsn: '',
  );

  void updatePhone(PhoneNumber phoneNumber) {
    initialNumber = phoneNumber;
    notifyListeners();
  }

  void navigateToForgotPassword(BuildContext context) {
    NavigationHelper.navigateToForgotPassword(context);
  }
}
