// ignore_for_file: public_member_api_docs

import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/resources/enums/gender.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/register.request.dto.dart';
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

  Gender? gender;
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
      create: (BuildContext context) => RegisterViewModel(AuthEndpoint()),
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

  bool _obscureTextPassword = true;

  bool get obscureText => _obscureTextPassword;

  bool _obscureTextConfirmPassword = true;

  bool get obscureTextConfirmPassword => _obscureTextConfirmPassword;

  void handleLogin(BuildContext context) async {
    if (!isConnected) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please check your internet connection')),
      );
    } else {
      // if (setupApi != null) {
      String message = "";
      ValidatorState validatePhoneNumber = ValidatorHelper.validatePhoneNumber(
        phoneController.text,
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
        // await authenticationService.authenticate(
        //   context,
        //   '${mobileNumber?.completeNumber}',
        //   passwordController.text,
        // );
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

  void updateVisibilityPassword(bool visibility) {
    _obscureTextPassword = visibility;
    notifyListeners();
  }

  void updateVisibilityConfirmPassword(bool visibility) {
    _obscureTextConfirmPassword = visibility;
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

  void updateTerms(bool? val) {
    termsAgreed = val ?? false;
    notifyListeners();
  }

  void updateGender(Gender? value) {
    gender = value;
    notifyListeners();
  }

  Future<void> handleSignUp(BuildContext context) async {
    final isFormValid = formKey.currentState?.validate() ?? false;

    String message = "";

    if (passwordController.text.isNotEmpty &&
        confirmPasswordController.text.isNotEmpty &&
        passwordController.text != confirmPasswordController.text) {
      message = 'Password and confirm password should be equal';
    }

    if (isFormValid && message.isEmpty) {
      FocusScope.of(context).unfocus();
      await authenticationService.signup(
        context,
        RegisterRequestDTO(
          username: usernameController.text,
          firstName: firstNameController.text,
          lastName: lastNameController.text,
          gender: gender?.id ?? 1,
          email: emailController.text,
          countryCode: '+${initialNumber.countryCode}',
          phoneNumber: initialNumber.nsn,
          password: passwordController.text,
          birthYear: birthYearController.text,
          termsAgree: termsAgreed,
        ),
      );
    } else {
      DialogService.of(context).showError(message);
    }
  }

  void updatePhone(PhoneNumber phoneNumber) {
    initialNumber = phoneNumber;
    notifyListeners();
  }
}
