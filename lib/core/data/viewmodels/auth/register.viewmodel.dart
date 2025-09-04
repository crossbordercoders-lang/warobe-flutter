// ignore_for_file: public_member_api_docs

import 'dart:developer';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:intl_mobile_field/countries.dart';
import 'package:intl_mobile_field/mobile_number.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/auth.endpoint.dart';
import 'package:wardrobe_flutter/core/data/states/connectivity.state.dart';
import 'package:wardrobe_flutter/core/services/helpers/validator.helper.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';
import 'package:wardrobe_flutter/core/services/ui/dialog.service.dart';

///
/// [RegisterViewModel]
///
class RegisterViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  RegisterViewModel(this.authEndpoint);

  AuthEndpoint? authEndpoint;

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  final formKey = GlobalKey<FormState>();

  final usernameNode = FocusNode();
  final firstNameNode = FocusNode();
  final lastNameNode = FocusNode();
  final genderNode = FocusNode();
  final emailNode = FocusNode();
  final phoneNode = FocusNode();
  final passwordNode = FocusNode();
  final confirmPasswordNode = FocusNode();
  final birthYearNode = FocusNode();

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController birthYearController = TextEditingController();

  String? gender;
  String countryCode = "+91";
  bool termsAgreed = false;

  KeyboardActionsConfig buildKeyboardConfig(BuildContext context) {
    return KeyboardActionsConfig(
      keyboardActionsPlatform: KeyboardActionsPlatform.ALL,
      keyboardBarColor: Colors.grey[200],
      nextFocus: true,
      actions: [
        KeyboardActionsItem(focusNode: usernameNode),
        KeyboardActionsItem(focusNode: firstNameNode),
        KeyboardActionsItem(focusNode: lastNameNode),
        KeyboardActionsItem(focusNode: emailNode),
        KeyboardActionsItem(focusNode: phoneNode),
        KeyboardActionsItem(focusNode: passwordNode),
        KeyboardActionsItem(focusNode: confirmPasswordNode),
        KeyboardActionsItem(focusNode: birthYearNode),
      ],
    );
  }

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<ConnectivityState, RegisterViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
  }) {
    return ChangeNotifierProxyProvider<ConnectivityState, RegisterViewModel>(
      create: (BuildContext context) =>
          RegisterViewModel(AuthEndpoint())..getDialCodeFromCountryCode(),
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
  static RegisterViewModel provide(BuildContext context, {bool listen = true}) {
    return Provider.of<RegisterViewModel>(context, listen: listen);
  }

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
      ValidatorState validatePhoneNumber = ValidatorHelper.validatePhoneNumber(
        mobileController.text,
      );
      ValidatorState validatePassword = ValidatorHelper.validatePassword(
        passwordController.text,
        minLength: null,
      );
      if (validatePhoneNumber.isNotValid) {
        message += validatePhoneNumber.message.toString();
      } else if (validatePassword.isNotValid) {
        message += validatePassword.message.toString();
      }

      if (validatePhoneNumber.isValid && validatePassword.isValid) {
        FocusScope.of(context).unfocus();
        await authenticationService.authenticate(
          context,
          '${mobileNumber?.completeNumber}',
          passwordController.text,
        );
      } else {
        DialogService.of(context).showError(message);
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

  Country? country;
  MobileNumber? mobileNumber;

  void selectedCountry(Country value) {
    country = value;
    notifyListeners();
  }

  void completeMobile(MobileNumber mobile) {
    mobileNumber = mobile;
    log(mobile.completeNumber);
    notifyListeners();
  }

  Future<void> getDialCodeFromCountryCode() async {
    country = countries.firstWhere((element) {
      return element.code ==
          (PlatformDispatcher.instance.locale.countryCode ?? 'US');
    });
    log(country!.code.toString());
    log(country!.dialCode.toString());
    log(country!.name.toString());
    notifyListeners();
  }

  void updateTerms(bool? val) {
    termsAgreed = val ?? false;
    notifyListeners();
  }

  void updateGender(String? val) {
    gender = val ?? '';
    notifyListeners();
  }

  void handleSignUp(BuildContext context) {
    if (formKey.currentState?.validate() == true) {
    } else {}
  }
}
