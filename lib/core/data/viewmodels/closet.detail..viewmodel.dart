import 'package:auto_route/auto_route.dart';
import 'package:dio/dio.dart';
import 'package:event_bus_plus/res/app_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';
import 'package:wardrobe_flutter/core/data/models/outfit.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/models/wardrobe.item.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/edit_wardrobe.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/closet.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/error.response.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/events/closet.delete.event.dart';
import 'package:wardrobe_flutter/core/events/closet.update.event.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';
import 'package:wardrobe_flutter/core/services/ui/dialog.service.dart';
import 'package:wardrobe_flutter/main.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/loader.dart';

///
/// [ClosetDetailViewModel]
///
class ClosetDetailViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  ClosetDetailViewModel({required this.closet}) {
    user = authenticationService.user;
  }

  final ClosetEndpoint _closetEndpoint = ClosetEndpoint();

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  ///
  User? user;

  ScrollController scrollController = ScrollController();

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<AuthState, ClosetDetailViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
    required Closet closet,
  }) {
    return ChangeNotifierProxyProvider<AuthState, ClosetDetailViewModel>(
      create: (BuildContext context) => ClosetDetailViewModel(closet: closet)
        ..initEventBus(context)
        ..getCloset(context),
      update: (_, AuthState state, ClosetDetailViewModel? previous) =>
          previous!..update(state),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  ///
  /// Provide a built ViewModel
  ///
  static ClosetDetailViewModel provide(
    BuildContext context, {
    bool listen = true,
  }) {
    return Provider.of<ClosetDetailViewModel>(context, listen: listen);
  }

  ///
  void update(AuthState state) {
    user = state.user;
    notifyListeners();
  }

  late Closet closet;

  var loading = false;

  void getCloset(BuildContext context) async {
    if (closet.id == null) return;

    loading = true;
    toggleBlocking(block: true, notify: true);
    try {
      final response = await _closetEndpoint.getCloset(closet.id!);
      closet = response.data(Closet.fromJson)!;
    } on DioException catch (e) {
      if (context.mounted && e is ErrorResponse) {
        DialogService.of(
          context,
        ).showError(e.handleErrorResponse() ?? e.message.toString());
      }
    } finally {
      loading = false;
      toggleBlocking(block: false, notify: true);
    }
  }

  void showCreateOutfitDialog(BuildContext context) async {
    final TextEditingController controller = TextEditingController();

    dynamic result = await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          backgroundColor: Colors.white,
          title: const Text(
            "Create your outfit",
            style: TextStyle(
              fontSize: 20,
              fontFamily: "PlaywriteUSModern",
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          content: TextFormField(
            controller: controller,
            decoration: InputDecoration(
              hintText: "Enter outfit name",
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.zero,
              ),
              hintStyle: const TextStyle(
                fontSize: 16,
                fontFamily: "PlaywriteUSModern",
                fontWeight: FontWeight.w400,
                color: Colors.black54,
              ),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 16,
                horizontal: 16,
              ),
              labelStyle: const TextStyle(
                fontSize: 16,
                fontFamily: "PlaywriteUSModern",
                fontWeight: FontWeight.w400,
                color: Colors.black,
              ),
            ),
            textInputAction: TextInputAction.done,
            keyboardType: TextInputType.text,
            textCapitalization: TextCapitalization.words,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context), // dismiss
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                String outfitName = controller.text.trim();
                if (outfitName.isNotEmpty) {
                  Navigator.pop(context, outfitName); // dismiss dialog
                }
              },
              child: const Text("Create"),
            ),
          ],
        );
      },
    );

    if (result != null && result is String && context.mounted) {
      navigateToOutfitCombination(context, result);
    }
  }

  void navigateToOutfitCombination(BuildContext context, String outfitName) {
    NavigationHelper.navigateToCreateOutfit(context, outfitName);
  }

  void navigateToMyOutfits(BuildContext context) {
    NavigationHelper.navigateToMyOutfits(context, closet);
  }

  void navigateToMyItems(BuildContext context) {
    NavigationHelper.navigateToMyItems(context, closet);
  }

  void initEventBus(BuildContext context) {
    wardrobeEventBus.on<AppEvent>().listen((event) async {
      if (event is ClosetUpdateEvent) {
        if (event.refresh) {
          if (event.closet != null && context.mounted) {
            closet = event.closet!;
          }
          notifyListeners();
          wardrobeEventBus.complete(ClosetUpdateEvent());
        }
      }
    });
  }

  Future<void> confirmDeleteCloset(BuildContext context) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text("Delete Closet"),
          content: const Text("Are you sure you want to delete this closet?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text("Delete"),
            ),
          ],
        );
      },
    );

    if (shouldDelete == true && context.mounted) {
      await deleteCloset(context);
    }
  }

  Future<void> deleteCloset(BuildContext context) async {
    try {
      EasyLoading.show(status: 'Deleting closet...', indicator: const Loader());
      await _closetEndpoint.delete(closet.id!);

      wardrobeEventBus.fire(ClosetDeleteEvent(refresh: true, closet: closet));
      EasyLoading.showSuccess('Deleted successfully...');
      if (context.mounted) AutoRouter.of(context).pop();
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

  void deleteItem(BuildContext context, Wardrobe item) async {
    closet.items?.remove(item);
    notifyListeners();
    try {
      final response = await _closetEndpoint.editCloset(
        closet.id!,
        EditWardrobeDTO(
          name: closet.name,
          items: closet.items?.map((e) => e.id!).toList() ?? [],
        ),
      );
      closet = response.data(Closet.fromJson)!;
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

  void deleteOutfit(BuildContext context, Outfit item) async {
    closet.outfits?.remove(item);
    notifyListeners();
    try {
      final response = await _closetEndpoint.editCloset(
        closet.id!,
        EditWardrobeDTO(
          name: closet.name,
          outfits: closet.outfits?.map((e) => e.id!).toList() ?? [],
        ),
      );
      closet = response.data(Closet.fromJson)!;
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
