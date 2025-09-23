// ignore_for_file: public_member_api_docs

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/consts/app.screen.codes.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/otp_request_dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/auth.endpoint.dart';
import 'package:wardrobe_flutter/core/data/states/connectivity.state.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';
import 'package:wardrobe_flutter/core/services/ui/dialog.service.dart';
import 'package:wardrobe_flutter/ui/screens/wrapper/global.wrapper.dart';

///
/// [OTPViewModel]
///
class OTPViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  OTPViewModel(this.authEndpoint, {required this.isRegister});

  AuthEndpoint? authEndpoint;

  bool isRegister;

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<ConnectivityState, OTPViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
    required bool isRegister,
  }) {
    return ChangeNotifierProxyProvider<ConnectivityState, OTPViewModel>(
      create: (BuildContext context) =>
          OTPViewModel(AuthEndpoint(), isRegister: isRegister),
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
  static OTPViewModel provide(BuildContext context, {bool listen = true}) {
    return Provider.of<OTPViewModel>(context, listen: listen);
  }

  final otpController = TextEditingController();

  void onVerify(BuildContext context) {
    final otp = otpController.text;
    if (otp.length == 6) {
      debugPrint("Entered OTP: $otp");
      handleOTPVerify(context);
    } else {
      DialogService.of(context).showError('Please enter 4-digit OTP');
    }
  }

  void handleOTPVerify(BuildContext context) async {
    if (!isConnected) {
      DialogService.of(
        context,
      ).showError('Please check your internet connection');
    } else {
      FocusScope.of(context).unfocus();
      await authenticationService.verify(
        context,
        OtpRequestDTO(code: otpController.text.toString()),
      );
    }
  }

  void resend(BuildContext context) async {
    if (!isConnected) {
      DialogService.of(
        context,
      ).showError('Please check your internet connection');
    } else {
      FocusScope.of(context).unfocus();
      await authenticationService.resend(context);
    }
  }

  bool isConnected = false;

  void updateConnectivityState(BuildContext context, ConnectivityState value) {
    isConnected = value.isConnected;
    notifyListeners();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FloatingTextController.textNotifier.value = AppScreenCodes.acc009;
    });
  }
}
