import 'dart:collection';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:injectable/injectable.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/app/kernel/application.dart';
import 'package:wardrobe_flutter/core/data/models/setup.model.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/login.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/responses/token.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/auth.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/token.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/user.endpoint.dart';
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

      final List<User> user = await authEndpoint.login(
        List.generate(1, (index) => LoginRequestDTO(userId, password)),
      );

      if (user.isNotEmpty == true && user.first.status != 'Fail') {
        EasyLoading.showSuccess('Login successful...');
        final currentUser = user.first;
        await _processAuthentication(currentUser.empId, currentUser);
        if (context.mounted) NavigationHelper.navigateToHome(context);
      } else {
        EasyLoading.showError('Invalid user id or password');
      }
    } catch (e) {
      EasyLoading.showError('Error $e');
    }
  }

  Future<void> getAccessToken() async {
    try {
      final setup = await authDAO.getSetup();

      HashMap<String, String> map = HashMap<String, String>();
      map['grant_type'] = 'client_credentials';
      map['scope'] = 'https://api.businesscentral.dynamics.com/.default';
      map['client_id'] = '${setup?.clientId.toString()}';
      map['client_secret'] = '${setup?.clientSecret.toString()}';

      final TokenResponseDTO response = await tokenEndpoint.getAccessToken(
        map,
        setup?.envId.toString(),
      );
      if (response.accessToken != null) {
        int expireTime =
            DateTime.now().add(const Duration(hours: 1)).millisecondsSinceEpoch;
        await authDAO.saveApiTokens(response.accessToken, null, expireTime);
        authState.fill(accessToken: response.accessToken);
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }

  ///
  /// Register
  ///
  // Future<void> register(BuildContext context, RegisterRequestDTO data) async {
  //   try {
  //     DialogService.of(context).showLoadingDialog();
  //     final List<LoginResponseDTO> response = await authEndpoint.register(
  //       data,
  //       "",
  //     );
  //     DialogService.of(context).closeLoadingDialog();
  //     /*if (response.isNotEmpty && response.first.status == "Success") {
  //     } else {
  //       await DialogService.of(context)
  //           .showError('Invalid details please try again later');
  //     }*/
  //   } catch (e) {
  //     DialogService.of(context).closeLoadingDialog();
  //     if (e is ErrorResponse) {
  //       DialogService.of(context).showError(
  //         'Something went wrong please try again',
  //         title: 'MicroLabs',
  //       );
  //     }
  //   }
  // }

  ///
  /// Initialize the service
  ///
  Future<void> initialize() async {
    await reset(clear: false);
    final User? user = await authDAO.getUser();
    reload(user);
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
            EasyLoading.show(status: 'Logged out successful...');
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

      final User? user = await authDAO.getUser();
      final String? accessToken = await authDAO.getAccessToken();
      // final String? refreshToken = await authDAO.getRefreshToken();
      final String? userId = await authDAO.getCustomerVehicleId();

      authState.fill(customerId: userId, user: user, accessToken: accessToken);
    } catch (e) {
      //
    }
  }

  /// reload user from api
  Future<void> reload(User? user) async {
    if (await authDAO.hasCustomerEmpId()) {
      try {
        if (await authDAO.getExpiresTimestamp() != null) {
          _checkRefreshToken();
        }
        // final setup = await authDAO.getSetup();
        final User? daoUser = await authDAO.getUser();

        // final LoginResponseDTO response = await authEndpoint.login(
        //   'MPOD_Key eq \'${user?.MPOD_Key ?? daoUser?.MPOD_Key}\'',
        //   setup?.api_env_id.toString(),
        //   setup?.api_company_id.toString(),
        // );

        // if (response.value?.isNotEmpty == true) {
        authDAO.saveUser(daoUser ?? user!);
        authState.setUser(daoUser ?? user!);
        // }
      } catch (e) {
        // if (e is ErrorResponse) {
        //   // Handle error from server
        // }
      }
    }
  }

  /// refresh user tokens
  Future<bool> refreshToken() async {
    try {
      final setup = await authDAO.getSetup();

      HashMap<String, String> map = HashMap<String, String>();
      map['grant_type'] = 'client_credentials';
      map['scope'] = 'https://api.businesscentral.dynamics.com/.default';
      map['client_id'] = '${setup?.clientId.toString()}';
      map['client_secret'] = '${setup?.clientSecret.toString()}';

      final TokenResponseDTO response = await tokenEndpoint.getAccessToken(
        map,
        setup?.envId.toString(),
      );
      if (response.accessToken != null) {
        int expireTime =
            DateTime.now().add(const Duration(hours: 1)).millisecondsSinceEpoch;
        await authDAO.saveApiTokens(response.accessToken, null, expireTime);
      }
      final String? userId = await authDAO.getCustomerVehicleId();
      final User? user = await authDAO.getUser();
      _processAuthentication(userId, user);
      return true;
    } catch (e) {
      // if (e is ErrorResponse) {
      //   // Handle error from server
      // }
      return false;
    }
  }

  void _checkRefreshToken() async {
    try {
      final int? expiresTimestamp = await authDAO.getExpiresTimestamp();
      if (expiresTimestamp != null &&
          expiresTimestamp < (DateTime.now().millisecondsSinceEpoch)) {
        // the tokens will expire in less than 1 hour so we try to refresh them
        await refreshToken();
      }
    } catch (e) {
      //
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

  Future<void> _processAuthentication(String? empId, User? user) async {
    try {
      await authDAO.saveCustomerEmpId(empId);
      await reset();
      await reload(user);
    } catch (e) {
      //
    }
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
