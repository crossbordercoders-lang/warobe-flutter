import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:injectable/injectable.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/app/kernel/application.dart';
import 'package:wardrobe_flutter/core/data/models/setup.model.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/login.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/otp_request_dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/refresh.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/register.request.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/responses/login.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/auth.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/token.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/user.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/data.response.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/error.response.dart';
import 'package:wardrobe_flutter/core/data/resources/storage/dao/auth.dao.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/core/services/ui/dialog.service.dart';

///
/// [AuthenticationService]
///
@singleton
class AuthenticationService {
  ///
  /// Authentication key
  ///
  static const String authenticationKey = 'authentication-key';

  ///
  /// [AuthDAO]
  ///
  final AuthDAO authDAO;

  ///
  /// [AuthEndpoint]
  ///
  late AuthEndpoint authEndpoint;

  ///
  /// [UserEndpoint]
  late UserEndpoint userEndpoint;

  TokenEndpoint tokenEndpoint = TokenEndpoint();

  ///
  /// [AuthState]
  late AuthState authState;

  ///
  /// Constructor
  ///
  AuthenticationService(this.authDAO) {
    authState = AuthState();
    authEndpoint = AuthEndpoint();
    userEndpoint = UserEndpoint();
  }

  ///
  /// Get injected [AuthenticationService]
  ///
  factory AuthenticationService.injected() => injector<AuthenticationService>();

  ///
  /// Check user is authenticated
  ///
  ///
  bool get authenticated => authState.user != null;

  ///
  /// Get authenticated user
  ///
  User? get user => authState.user;

  ///
  /// Authenticate
  ///
  Future<void> authenticate(
    BuildContext context,
    String userId,
    String password,
  ) async {
    try {
      EasyLoading.show(status: 'Login...');

      final DataResponse response = await authEndpoint.login(
        LoginRequestDTO(userId, password),
      );

      LoginResponseDTO? login = response.data(LoginResponseDTO.fromJson);
      bool isSuccess =
          login?.accessToken != null &&
          login?.refreshToken != null &&
          login?.expiresIn != null &&
          await _processAuthentication(
            login!.accessToken!,
            login.refreshToken!,
            login.expiresIn!,
          );

      if (isSuccess) {
        final User? user = await authDAO.getUser();

        if (user?.isPhoneVerified == false) {
          try {
            if (context.mounted) await resend(context, show: false);
          } catch (e) {
            return;
          }
          if (context.mounted) NavigationHelper.navigateToOTO(context, false);
        } else {
          EasyLoading.showSuccess('Login successful...');
          if (context.mounted) NavigationHelper.navigateToHome(context);
        }
      } else {
        EasyLoading.showError('Invalid user id or password');
      }
    } on DioException catch (e) {
      if (e.response?.data is Map<String, dynamic> &&
          (e.response?.data as Map<String, dynamic>).containsValue(
            'invalid_grant',
          )) {
        EasyLoading.showError('Invalid user id or password');
      } else if (e.error is SocketException) {
        if (context.mounted) {
          EasyLoading.showError('Please check your Internet');
        }
      } else {
        EasyLoading.showError('${e.message}');
      }
    } catch (e) {
      EasyLoading.showError('Error $e');
    } finally {
      EasyLoading.dismiss();
    }
  }

  // Future<void> getAccessToken() async {
  //   try {
  //     final setup = await authDAO.getSetup();
  //
  //     HashMap<String, String> map = HashMap<String, String>();
  //     map['grant_type'] = 'client_credentials';
  //     map['scope'] = 'https://api.businesscentral.dynamics.com/.default';
  //     map['client_id'] = '${setup?.clientId.toString()}';
  //     map['client_secret'] = '${setup?.clientSecret.toString()}';
  //
  //     final TokenResponseDTO response = await tokenEndpoint.getAccessToken(
  //       map,
  //       setup?.envId.toString(),
  //     );
  //     if (response.accessToken != null) {
  //       int expireTime = DateTime.now()
  //           .add(const Duration(days: 15))
  //           .millisecondsSinceEpoch;
  //       await authDAO.saveApiTokens(response.accessToken, null, expireTime);
  //       authState.fill(accessToken: response.accessToken);
  //     }
  //   } catch (e) {
  //     if (kDebugMode) {
  //       print(e);
  //     }
  //   }
  // }

  ///
  /// Register
  ///
  Future<void> signup(BuildContext context, RegisterRequestDTO data) async {
    try {
      EasyLoading.show(status: 'Registering...');
      final DataResponse response = await authEndpoint.signup(data);
      LoginResponseDTO? login = response.data(LoginResponseDTO.fromJson);
      bool isSuccess =
          login?.accessToken != null &&
          login?.refreshToken != null &&
          login?.expiresIn != null &&
          await _processAuthentication(
            login!.accessToken!,
            login.refreshToken!,
            login.expiresIn!,
          );
      if (isSuccess) {
        EasyLoading.showSuccess(
          'Registration successful, OTP sent to your mobile number',
        );
        if (context.mounted) NavigationHelper.navigateToOTO(context, true);
      } else {
        EasyLoading.showError('Invalid user id or password');
      }
    } on DioException catch (e) {
      if (e is ErrorResponse) {
        EasyLoading.showError(e.handleErrorResponse() ?? e.message.toString());
      } else if (e.error is SocketException) {
        EasyLoading.showError('Please check your Internet');
      } else {
        EasyLoading.showError('${e.message}');
      }
    } catch (e) {
      EasyLoading.showError('Error $e');
    } finally {
      EasyLoading.dismiss();
    }
  }

  ///
  /// Register
  ///
  Future<void> verify(BuildContext context, OtpRequestDTO dto) async {
    try {
      EasyLoading.show(status: 'Verify User...');
      final DataResponse response = await authEndpoint.verify(dto);
      User? data = response.data(User.fromJson);

      if (data != null) {
        EasyLoading.showSuccess('Verification successful');

        authState.setUser(data);
        await authDAO.saveUser(data);

        if (context.mounted) NavigationHelper.navigateToHome(context);
      }
    } on DioException catch (e) {
      if (e is ErrorResponse) {
        EasyLoading.showError(e.handleErrorResponse() ?? e.message.toString());
      } else if (e.error is SocketException) {
        EasyLoading.showError('Please check your Internet');
      } else {
        EasyLoading.showError('${e.message}');
      }
    } catch (e) {
      EasyLoading.showError('Error $e');
    } finally {
      EasyLoading.dismiss();
    }
  }

  ///
  /// Register
  ///
  Future<void> resend(BuildContext context, {bool show = true}) async {
    try {
      if (show) EasyLoading.show(status: 'Resending OTP...');
      final DataResponse response = await authEndpoint.resend();
      User? data = response.data(User.fromJson);

      if (data != null) {
        EasyLoading.showSuccess('OTP sent successfully');
      }
    } on DioException catch (e) {
      if (e is ErrorResponse) {
        EasyLoading.showError(e.handleErrorResponse() ?? e.message.toString());
      } else if (e.error is SocketException) {
        EasyLoading.showError('Please check your Internet');
      } else {
        EasyLoading.showError('${e.message}');
      }
    } catch (e) {
      EasyLoading.showError('Error $e');
    } finally {
      EasyLoading.dismiss();
    }
  }

  ///
  /// Initialize the service
  ///
  Future<void> initialize() async {
    await reset(clear: false);
    reload();
  }

  ///
  /// Logout
  ///
  Future<void> logout(BuildContext context, Function(bool) callback) async {
    await DialogService.of(context).showAlert(
      Application().parameters.appName,
      'Are you sure want to logout ?',
      actions: <DialogAction<dynamic>>[
        DialogAction<dynamic>(
          label: 'Cancel',
          callback: () {
            callback(false);
          },
        ),
        DialogAction<dynamic>(
          label: 'Logout',
          callback: () async {
            EasyLoading.show(status: 'Logging out...');
            // if (context.mounted) DialogService.of(context).showLoadingDialog();
            await authDAO.drop();
            authState.clearAll();
            EasyLoading.showSuccess('Logged out successful...');
            // if (context.mounted) DialogService.of(context).closeLoadingDialog();
            callback(true);
          },
        ),
      ],
    );
  }

  ///
  /// Logout
  ///
  Future<void> deleteAccount(
    BuildContext context,
    Function(bool) callback,
  ) async {
    await DialogService.of(context).showAlert(
      Application().parameters.appName,
      'Are you sure want to delete your account?',
      actions: <DialogAction<dynamic>>[
        DialogAction<dynamic>(
          label: 'Cancel',
          callback: () {
            callback(false);
          },
        ),
        DialogAction<dynamic>(
          label: 'Delete',
          callback: () async {
            /*DialogService.of(context).showLoadingDialog();

                final uuId = await authDAO.getCustomerUId();
                final country = await authDAO.getCountryCode();

                final List<LoginResponseDTO> response =
                    await authEndpoint.deleteMyAccount("", "");

                DialogService.of(context).closeLoadingDialog();

                if (response?.isNotEmpty == true &&
                    response!.first.Status == "Success") {
                  await authDAO.drop();
                  authState.clearAll();
                  callback(true);
                } else {
                  DialogService.of(context).showError(
                      'Something went wrong please try again',
                      title: 'MicroLabs');
                }*/
          },
        ),
      ],
    );
  }

  ///
  /// recover
  ///
  // Future<void> recover(
  //   BuildContext context,
  //   String? email,
  //   VoidCallback onClose,
  // ) async {
  //   try {
  //     await authEndpoint.recover(RecoverRequestDTO(email: email!));
  //     await DialogService.of(
  //       context,
  //     ).showSuccess(tr(LocaleKeys.recoveryAlert), callback: onClose);
  //   } catch (e) {
  //     //
  //   }
  // }

  ///
  /// Reset the service
  ///
  Future<void> reset({bool clear = true}) async {
    try {
      if (clear) authState.clearAll();
      User? user;
      try {
        user = await authDAO.getUser();
      } catch (_) {}
      final String? accessToken = await authDAO.getAccessToken();
      final String? userId = await authDAO.getCustomerVehicleId();

      authState.fill(customerId: userId, user: user, accessToken: accessToken);
    } catch (e) {
      //
    }
  }

  /// reload user from api
  Future<bool> reload() async {
    if (authState.accessToken != null) {
      try {
        final DataResponse response = await userEndpoint.me();
        _checkRefreshToken();
        final User? data = response.data<User>(User.fromJson);
        if (data != null) {
          authState.setUser(data);
          await authDAO.saveUser(data);
          return true;
        }
      } catch (e) {
        debugPrint(e.toString());
        if (e is ErrorResponse) {
          // Handle error from server
        }
      }
    }
    return false;
  }

  /// refresh user tokens
  Future<bool> refreshToken() async {
    final String? refreshToken = await authDAO.getRefreshToken();
    if (refreshToken != null) {
      try {
        LoginResponseDTO? loginResponseDTO = await authEndpoint.refreshToken(
          RefreshRequestDTO(refreshToken),
        );

        return _processAuthentication(
          loginResponseDTO.accessToken!,
          loginResponseDTO.refreshToken!,
          loginResponseDTO.expiresIn!,
        );
      } catch (e) {
        debugPrint(e.toString());
        if (e is ErrorResponse) {
          // Handle error from server
        }
      }
    }
    return false;
  }

  void _checkRefreshToken() async {
    try {
      final int? expiresTimestamp = await authDAO.getExpiresTimestamp();
      if (expiresTimestamp != null) {
        final DateTime expirationTime = DateTime.fromMillisecondsSinceEpoch(
          expiresTimestamp,
        );
        if (DateTime.now().isAfter(expirationTime)) {
          await refreshToken();
        }
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  /// check if the user is authenticated
  /// otherwise redirect him to the authenticatio process
  Future<bool> checkAndRedirect(BuildContext context) async {
    final bool checked = authenticated;
    if (!checked) {
      // Await all the process using async/await before returning the
      // response true or false
    }
    return checked;
  }

  Future<bool> _processAuthentication(
    String accessToken,
    String refreshToken,
    int expiresIn,
  ) async {
    try {
      final expireDay = expiresIn / 86400;
      debugPrint('expireDay $expireDay');
      await authDAO.saveApiTokens(
        accessToken,
        refreshToken,
        DateTime.now()
            .add(Duration(days: expireDay.toInt()))
            .millisecondsSinceEpoch,
      );
      await reset();
      return await reload();
    } catch (e) {
      debugPrint(e.toString());
    }
    return false;
  }

  ///
  /// updateUser
  ///
  // Future<bool> updateUser(
  //   BuildContext context,
  //   UserUpdateRequestDTO requestDTO,
  // ) async {
  //   try {
  //     final DataResponse response = await userEndpoint.updateUser(
  //       "",
  //       "",
  //       requestDTO,
  //     );
  //     // handled when refresh token is not null
  //     if (await authDAO.getRefreshToken() != null) {
  //       _checkRefreshToken();
  //     }
  //     final User? data = response.data<User>(User.fromJson);
  //     if (data != null) {
  //       authDAO.saveUser(data);
  //       authState.setUser(data);
  //       return true;
  //     } else {
  //       return false;
  //     }
  //   } catch (e) {
  //     if (e is ErrorResponse) {
  //       await DialogService.of(context).showError(
  //         (e.handleErrorResponse() ?? tr(LocaleKeys.unknownError)).capitalize(),
  //       );
  //     }
  //     return false;
  //   }
  // }

  Future<void> saveSetup(Setup setup) async {
    await authDAO.saveSetup(setup);
  }
}

/// [AuthenticationData]
class AuthenticationData {
  /// email
  final String email;

  /// password
  final String password;

  /// Constructor
  AuthenticationData({required this.email, required this.password});
}
