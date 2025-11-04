import 'package:auto_route/auto_route.dart';
import 'package:dio/dio.dart';
import 'package:event_bus_plus/event_bus_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/outfit.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/add_to_wardrobe.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/outfit.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/user.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/error.response.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/events/outfit.update.event.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';
import 'package:wardrobe_flutter/core/services/ui/dialog.service.dart';
import 'package:wardrobe_flutter/main.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/loader.dart';

///
/// [OutfitResultViewModel]
///
class OutfitResultViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  OutfitResultViewModel({this.outfit}) {
    user = authenticationService.user;
  }

  final OutfitEndpoint _outfitEndpoint = OutfitEndpoint();

  final UserEndpoint _userEndpoint = UserEndpoint();

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  final Outfit? outfit;

  ///
  User? user;

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<AuthState, OutfitResultViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
    Outfit? outfit,
  }) {
    return ChangeNotifierProxyProvider<AuthState, OutfitResultViewModel>(
      create: (BuildContext context) => OutfitResultViewModel(outfit: outfit)
        ..getUser(context)
        ..initEventBus(context),
      update: (_, AuthState state, OutfitResultViewModel? previous) =>
          previous!..update(state),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  ///
  /// Provide a built ViewModel
  ///
  static OutfitResultViewModel provide(
    BuildContext context, {
    bool listen = true,
  }) {
    return Provider.of<OutfitResultViewModel>(context, listen: listen);
  }

  ///
  void update(AuthState state) async {
    user = state.user;
    notifyListeners();
  }

  void navigateToOutfitDetailPopAndPush(BuildContext context) {
    NavigationHelper.navigateToOutfitDetailPopAndPush(context, outfit!);
  }

  final reasons = <Reason>[
    Reason('color', 'Didn\'t like color'),
    Reason('fit', 'Didn\'t like fit'),
    Reason('style', 'Didn\'t like style'),
    Reason('other', 'Other'),
  ];
  String? selectedReason;
  final TextEditingController notesController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  void updateReason(String? value) {
    selectedReason = value;
    notifyListeners();
  }

  void dislikeOutfit(BuildContext context, String reason) async {
    try {
      EasyLoading.show(status: 'Submitting feedback...', indicator: Loader());
      await _outfitEndpoint.update(
        outfit!.id!,
        AddToWardrobeDTO(isLiked: false, review: reason),
      );

      if (context.mounted) {
        await DialogService.of(context)
            .showSuccess(
              'The administrator will review your request, and if your reason is approved, the credit will be reinstated to your account. Thank you.',
              title: 'Feedback submitted 🎉',
            )
            .then((void value) {
              if (context.mounted) AutoRouter.of(context).pop();
            });
      }
    } on DioException catch (e) {
      if (context.mounted && e is ErrorResponse) {
        DialogService.of(
          context,
        ).showError(e.handleErrorResponse() ?? e.message.toString());
      }
    } finally {
      EasyLoading.dismiss();
      toggleBlocking(block: false, notify: true);
    }
  }

  void getUser(BuildContext context) async {
    toggleBlocking(block: true, notify: true);
    try {
      final response = await _userEndpoint.me();
      user = response.data(User.fromJson);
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

  void initEventBus(BuildContext context) {
    wardrobeEventBus.on<AppEvent>().listen((event) async {
      if (event is OutfitUpdateEvent) {
        if (event.refresh) {
          wardrobeEventBus.complete(OutfitUpdateEvent());
          if (context.mounted) AutoRouter.of(context).pop();
        }
      }
    });
  }
}

class Reason {
  final String key;
  final String value;

  Reason(this.key, this.value);
}
