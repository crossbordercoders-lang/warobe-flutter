import 'dart:async';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/ui/styles/constants.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/text_variant.dart';
import 'package:wardrobe_flutter/ui/widgets/utilities/circular_progress.dart';

/// [DialogAction]
class DialogAction<T> {
  ///
  /// label
  ///
  final String label;

  ///
  /// callback
  ///
  final T Function()? callback;

  ///
  /// isDefault
  ///
  final bool isDefault;

  ///
  /// isDestructive
  ///
  final bool isDestructive;

  ///
  /// Constructor
  ///
  DialogAction({
    required this.label,
    this.callback,
    this.isDefault = false,
    this.isDestructive = false,
  });

  ///
  /// Callback when action button pressed
  ///
  void onPressed(BuildContext innerContext) {
    T? result;
    if (callback != null) result = callback!();
    Navigator.pop(innerContext, result);
  }
}

///
/// [DialogService]
///
class DialogService {
  late BuildContext _context;
  bool _isLoadingDialogOpened = false;

  static DialogService? _instance;

  ///
  /// Get instance of [DialogService]
  ///
  factory DialogService.of(BuildContext context) {
    _instance ??= DialogService._();
    return _instance!.._context = context;
  }

  DialogService._();

  ///
  /// Close the loading dialog
  ///
  void closeLoadingDialog() {
    if (_isLoadingDialogOpened) {
      Navigator.of(_context, rootNavigator: true).pop();
      _isLoadingDialogOpened = false;
    }
  }

  ///
  /// Show alert dialog
  ///
  Future<T?> showAlert<T>(
    String? title,
    String message, {
    List<DialogAction<dynamic>>? actions,
    bool dismissable = false,
  }) {
    return showDialog<T>(
      context: _context,
      barrierDismissible: dismissable || actions == null,
      builder:
          (BuildContext dialogContext) =>
              !kIsWeb && Platform.isIOS
                  ? _buildiOSAlertDialog(
                    dialogContext,
                    title,
                    message,
                    actionsList: actions,
                  )
                  : _buildAndroidAlertDialog(
                    dialogContext,
                    title,
                    message,
                    actionsList: actions,
                  ),
    );
  }

  ///
  /// Show alert dialog
  ///
  Future<T?> showSuccessAlert<T>(
    String message, {
    List<DialogAction<dynamic>>? actions,
    bool dismissable = false,
  }) {
    return showDialog<T>(
      context: _context,
      barrierDismissible: dismissable || actions == null,
      barrierColor: Colors.transparent,
      builder:
          (BuildContext dialogContext) =>
              !kIsWeb && Platform.isIOS
                  ? _buildiOSAlertDialog(
                    dialogContext,
                    '',
                    message,
                    actionsList: actions,
                  )
                  : _buildAndroidSuccessAlertDialog(
                    dialogContext,
                    message,
                    actionsList: actions,
                  ),
    );
  }

  ///
  /// Show custom dialog
  ///
  Future<T?> showCustomDialog<T>(
    WidgetBuilder builder, {
    bool barrierDismissible = false,
    bool dismissible = true,
    BorderRadius? borderRadius,
    bool isAlertDialog = false,
    EdgeInsets? padding,
    VoidCallback? onPop,
  }) {
    return showDialog<T>(
      barrierColor: Colors.transparent,
      context: _context,
      builder: (BuildContext context) {
        return PopScope(
          canPop: dismissible,
          onPopInvokedWithResult: (didPop, result) {
            if (onPop != null) onPop();
          },
          child:
              isAlertDialog
                  ? Builder(builder: builder)
                  : Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Material(
                        elevation: 4,
                        borderRadius:
                            borderRadius ?? AppConstants.dialogBorderRadius,
                        child: Container(
                          padding: padding ?? const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius:
                                borderRadius ?? AppConstants.dialogBorderRadius,
                          ),
                          child: Material(
                            color: Colors.white,
                            textStyle: Theme.of(context).textTheme.bodyMedium!
                                .copyWith(color: Color(0xFF7e7e7e)),
                            child: Builder(builder: builder),
                          ),
                        ),
                      ),
                    ),
                  ),
        );
      },
      barrierDismissible: barrierDismissible,
    );
  }

  ///
  /// Show error dialog
  ///
  Future<T?> showError<T>(
    String message, {
    VoidCallback? callback,
    String? title,
  }) {
    return showAlert<T>(
      title ?? 'Error',
      message,
      actions: <DialogAction<dynamic>>[
        DialogAction<dynamic>(label: 'OK', isDefault: true, callback: callback),
      ],
    );
  }

  ///
  /// Show info dialog
  ///
  Future<T?> showInfo<T>(String message, {VoidCallback? callback}) {
    return showAlert<T>(
      'Information',
      message,
      actions: <DialogAction<dynamic>>[
        DialogAction<dynamic>(label: 'OK', isDefault: true, callback: callback),
      ],
    );
  }

  ///
  /// Allow to show a indefinite circular progress dialog
  /// To close the dialog if `dismissible` is set to false (default)
  /// you must call `Navigator.of(_context).pop()`
  /// otherwise you can either call it
  /// or press Back button in Android device.
  ///
  /// It returns a StreamController
  /// to update text under the circular progress widget
  ///
  StreamController<String> showLoadingDialog({bool dismissible = false}) {
    if (_isLoadingDialogOpened) {
      closeLoadingDialog();
    }

    final StreamController<String> controller = StreamController<String>();

    _isLoadingDialogOpened = true;

    showCustomDialog<dynamic>(
      (BuildContext innerContext) {
        return Container(
          color: Colors.white,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SizedBox(
                width: 48,
                height: 48,
                child: CircularProgress(
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF7e7e7e)),
                ),
              ),
              StreamBuilder<String>(
                stream: controller.stream,
                builder: (_, AsyncSnapshot<String> snapshot) {
                  if (snapshot.hasData) {
                    return Container(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: TextVariant(
                        snapshot.data!,
                        variantType: TextVariantType.body1,
                        color: Color(0xFF7e7e7e),
                      ),
                    );
                  } else {
                    return const SizedBox();
                  }
                },
              ),
            ],
          ),
        );
      },
      dismissible: dismissible,
      onPop: () {
        _isLoadingDialogOpened = false;
      },
    );

    return controller;
  }

  /// close progress dialog
  void closeProgressDialog() {
    Navigator.pop(_context);
  }

  /// progress dialog
  ValueNotifier<double> showProgressDialog(
    String title, {
    required VoidCallback onCancel,
    bool popOnCancel = true,
  }) {
    final ValueNotifier<double> notifier = ValueNotifier<double>(0);

    showCustomDialog<dynamic>(
      (BuildContext innerContext) {
        return AlertDialog(
          content: Container(
            padding: const EdgeInsets.only(top: 12, right: 5, left: 5),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                TextVariant(
                  title,
                  color: Color(0xFF7e7e7e),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                const SizedBox(height: 24),
                ValueListenableBuilder<double>(
                  valueListenable: notifier,
                  builder: (BuildContext context, double value, _) {
                    return LinearProgressIndicator(
                      color: Color(0xFF0E6C93),
                      value: value,
                    );
                  },
                ),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      onCancel();
                      if (popOnCancel) {
                        Navigator.pop(innerContext);
                      }
                    },
                    child: TextVariant(
                      'Cancel',
                      color: Colors.black,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
      isAlertDialog: true,
      dismissible: false,
    );

    return notifier;
  }

  ///
  /// Show prompt dialog
  ///
  Future<bool?> showPrompt(
    String title,
    String message, {
    bool dismissable = false,
    String? cancelText,
    String? validText,
  }) {
    final List<DialogAction<bool>> actions = <DialogAction<bool>>[
      DialogAction<bool>(
        label: validText ?? 'Yes',
        isDestructive: true,
        callback: () => true,
      ),
      DialogAction<bool>(
        label: cancelText ?? 'No',
        isDefault: true,
        callback: () => false,
      ),
    ];
    return showDialog<bool>(
      context: _context,
      barrierDismissible: dismissable,
      barrierColor: Colors.transparent,
      builder:
          (BuildContext dialogContext) =>
              !kIsWeb && Platform.isIOS
                  ? _buildiOSAlertDialog(
                    dialogContext,
                    title,
                    message,
                    actionsList: actions,
                  )
                  : _buildAndroidAlertDialog(
                    dialogContext,
                    title,
                    message,
                    actionsList: actions,
                  ),
    );
  }

  ///
  /// Show success dialog
  ///
  Future<T?> showSuccess<T>(String message, {VoidCallback? callback}) {
    return showAlert<T>(
      'Success',
      message,
      actions: <DialogAction<dynamic>>[
        DialogAction<dynamic>(label: 'OK', isDefault: true, callback: callback),
      ],
    );
  }

  ///
  /// Show warning dialog
  ///
  Future<T?> showWarning<T>(String message, {VoidCallback? callback}) {
    return showAlert<T>(
      'Warning',
      message,
      actions: <DialogAction<dynamic>>[
        DialogAction<dynamic>(label: 'OK', isDefault: true, callback: callback),
      ],
    );
  }

  Widget _buildAndroidAlertDialog(
    BuildContext context,
    String? title,
    String message, {
    List<DialogAction<dynamic>>? actionsList,
  }) {
    final List<TextButton> actions = <TextButton>[];
    if (actionsList != null) {
      // ignore: avoid_function_literals_in_foreach_calls
      actionsList.forEach((DialogAction<dynamic> action) {
        actions.add(
          TextButton(
            onPressed: () => action.onPressed(context),
            child: TextVariant(
              action.label.toUpperCase(),
              color: Color(0xFF0E6C93),
              variantType: TextVariantType.labelLarge,
            ),
          ),
        );
      });
    }

    return AlertDialog(
      title:
          title != null
              ? TextVariant(
                title,
                variantType: TextVariantType.headlineSmall,
                color: Color(0xFF000000),
              )
              : null,
      backgroundColor: Colors.white,
      shape: AppConstants.dialogShapeBorder,
      content: TextVariant(
        message,
        variantType: TextVariantType.body1,
        color: Color(0xFF7e7e7e),
      ),
      actions: actions,
    );
  }

  Widget _buildAndroidSuccessAlertDialog(
    BuildContext context,
    String message, {
    List<DialogAction<dynamic>>? actionsList,
  }) {
    final List<TextButton> actions = <TextButton>[];
    if (actionsList != null) {
      // ignore: avoid_function_literals_in_foreach_calls
      actionsList.forEach((DialogAction<dynamic> action) {
        actions.add(
          TextButton(
            onPressed: () => action.onPressed(context),
            child: TextVariant(
              action.label.toUpperCase(),
              color: Color(0xFF0E6C93),
              variantType: TextVariantType.labelLarge,
            ),
          ),
        );
      });
    }

    return AlertDialog(
      title: Align(
        alignment: Alignment.center,
        child: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: const Color(0xff2f302f), width: 2.5),
          ),
          child: const Icon(Icons.check, size: 40, color: Color(0xff2f302f)),
        ),
      ),
      backgroundColor: Colors.white,
      shape: AppConstants.dialogShapeBorder,
      content: TextVariant(
        message,
        variantType: TextVariantType.body1,
        color: Colors.black,
      ),
      actions: actions,
    );
  }

  Widget _buildiOSAlertDialog(
    BuildContext context,
    String? title,
    String message, {
    List<DialogAction<dynamic>>? actionsList,
  }) {
    final List<CupertinoDialogAction> actions = <CupertinoDialogAction>[];
    if (actionsList != null) {
      // ignore: avoid_function_literals_in_foreach_calls
      actionsList.forEach((DialogAction<dynamic> action) {
        actions.add(
          CupertinoDialogAction(
            onPressed: () => action.onPressed(context),
            isDefaultAction: action.isDefault,
            isDestructiveAction: action.isDestructive,
            child: Text(action.label),
          ),
        );
      });
    }

    return CupertinoAlertDialog(
      title: title != null ? Text(title) : null,
      content: Text(message),
      actions: actions,
    );
  }
}
