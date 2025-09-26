// ignore_for_file: public_member_api_docs

import 'dart:io';
import 'dart:ui' as ui;

import 'package:auto_route/auto_route.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/resources/enums/gender.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/update.request.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/user.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/data.response.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/error.response.dart';
import 'package:wardrobe_flutter/core/data/states/connectivity.state.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/core/services/helpers/validator.helper.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';
import 'package:wardrobe_flutter/core/services/ui/dialog.service.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/loader.dart';

///
/// [EditProfileViewModel]
///
class EditProfileViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  EditProfileViewModel() {
    user = authenticationService.user;
  }

  User? user;

  final UserEndpoint _userEndpoint = UserEndpoint();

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
  bool showChangePassword = false;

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
  static ChangeNotifierProxyProvider<ConnectivityState, EditProfileViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
  }) {
    return ChangeNotifierProxyProvider<ConnectivityState, EditProfileViewModel>(
      create: (BuildContext context) => EditProfileViewModel()..init(context),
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
  static EditProfileViewModel provide(
    BuildContext context, {
    bool listen = true,
  }) {
    return Provider.of<EditProfileViewModel>(context, listen: listen);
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

  void updateGender(Gender? value) {
    gender = value;
    notifyListeners();
  }

  void updatePhone(PhoneNumber phoneNumber) {
    initialNumber = phoneNumber;
    notifyListeners();
  }

  void updatePassword(BuildContext context) {
    showChangePassword = !showChangePassword;
    notifyListeners();
  }

  void init(BuildContext context) {
    if (user == null) return;

    usernameController.text = user!.userName ?? '';
    firstNameController.text = user!.firstName ?? '';
    lastNameController.text = user!.lastName ?? '';
    emailController.text = user!.email ?? '';
    birthYearController.text = user!.birthYear ?? '';
    gender = user?.gender;

    initialNumber = PhoneNumber.parse(user!.phone.toString());

    notifyListeners();
  }

  void updateUser(BuildContext context) async {
    final isFormValid = formKey.currentState?.validate() ?? false;
    if (isFormValid) {
      FocusScope.of(context).unfocus();

      toggleBlocking(block: true, notify: true);
      try {
        DataResponse response = await _userEndpoint.update(
          UpdateRequestDTO(
            username: usernameController.text,
            firstName: firstNameController.text,
            lastName: lastNameController.text,
            gender: gender?.id,
            email: emailController.text,
            password: passwordController.text.isEmpty
                ? null
                : passwordController.text,
            birthYear: birthYearController.text,
          ),
        );
        User? user = response.data(User.fromJson);
        if (user != null) {
          authenticationService.authDAO.saveUser(user);
          authenticationService.authState.setUser(user);
        }
        if (context.mounted) AutoRouter.of(context).pop();
      } on DioException catch (e) {
        if (context.mounted && e is ErrorResponse) {
          DialogService.of(
            context,
          ).showError(e.handleErrorResponse() ?? e.message.toString());
        }
      } finally {
        toggleBlocking(block: false, notify: true);
      }
    }
  }

  // You can replace your old `image` function with this one.
  void showImagePickerOptions(BuildContext context) async {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (builder) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Wrap(
              children: <Widget>[
                // Gallery Option
                ListTile(
                  leading: const Icon(Icons.photo_library),
                  title: const Text('Choose from Gallery'),
                  onTap: () {
                    _pickImage(ImageSource.gallery, context);
                    Navigator.of(context).pop(); // Close the bottom sheet
                  },
                ), // Camera Option
                ListTile(
                  leading: const Icon(Icons.camera_alt),
                  title: const Text('Take a Photo'),
                  onTap: () {
                    _pickImage(ImageSource.camera, context);
                    Navigator.of(context).pop(); // Close the bottom sheet
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Helper function to handle the actual image picking
  Future<void> _pickImage(ImageSource source, BuildContext context) async {
    final pickedFile = await ImagePicker().pickImage(
      source: source,
      imageQuality: null, // Optional: You can set image quality
    );

    if (pickedFile != null && context.mounted) {
      uploadAvatar(context, pickedFile);
    }
  }

  void uploadAvatar(BuildContext context, XFile pickedFile) async {
    try {
      final file = File(pickedFile.path);

      // Compress to about 70% quality
      final compressed = await FlutterImageCompress.compressAndGetFile(
        file.absolute.path,
        "${file.path}_compressed.jpg",
        quality: 70, // Quality percentage (not exact size but close)
      );

      debugPrint("Original: ${file.lengthSync()} bytes");
      debugPrint("Compressed: ${File(compressed!.path).lengthSync()} bytes");

      DataResponse response = await _userEndpoint.avatar(File(compressed.path));
      User? user = response.data(User.fromJson);
      if (user != null) {
        authenticationService.authDAO.saveUser(user);
        authenticationService.authState.setUser(user);
      }
      if (context.mounted) AutoRouter.of(context).pop();
    } on DioException catch (e) {
      if (context.mounted && e is ErrorResponse) {
        DialogService.of(
          context,
        ).showError(e.handleErrorResponse() ?? e.message.toString());
      }
    } finally {
      toggleBlocking(block: false, notify: true);
    }
  }

  void deleteAccount(BuildContext context) async {
    await AuthenticationService.injected().deleteAccount(context, (p0) async {
      if (p0) {
        try {
          EasyLoading.show(
            status: 'Deleting your account...',
            indicator: const Loader(),
            maskType: EasyLoadingMaskType.black,
          );

          await _userEndpoint.deleteAccount();
          await authenticationService.authDAO.drop();
          authenticationService.authState.clearAll();

          EasyLoading.showSuccess('Account deleted successfully...');

          if (context.mounted) NavigationHelper.navigateToLogin(context);
        } on DioException catch (e) {
          if (context.mounted && e is ErrorResponse) {
            DialogService.of(
              context,
            ).showError(e.handleErrorResponse() ?? e.message.toString());
          }
        } finally {
          EasyLoading.dismiss();
        }
      }
    });
  }
}
