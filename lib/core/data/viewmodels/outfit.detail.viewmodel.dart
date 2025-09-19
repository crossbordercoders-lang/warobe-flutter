import 'package:auto_route/auto_route.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';
import 'package:wardrobe_flutter/core/data/models/item.dart';
import 'package:wardrobe_flutter/core/data/models/outfit.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/models/wardrobe.item.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/add_to_wardrobe.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/attributes.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/closet.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/outfit.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/error.response.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/events/outfit.delete.event.dart';
import 'package:wardrobe_flutter/core/events/outfit.update.event.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';
import 'package:wardrobe_flutter/core/services/ui/dialog.service.dart';
import 'package:wardrobe_flutter/main.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/loader.dart';

///
/// [OutfitDetailViewModel]
///
class OutfitDetailViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  OutfitDetailViewModel({this.outfit}) {
    user = authenticationService.user;
  }

  final OutfitEndpoint _outfitEndpoint = OutfitEndpoint();
  final ClosetEndpoint _closetEndpoint = ClosetEndpoint();
  final AttributesEndpoint _attributesEndpoint = AttributesEndpoint();

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  Outfit? outfit;

  ///
  User? user;

  TextEditingController outfitNameController = TextEditingController();

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<AuthState, OutfitDetailViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
    Outfit? outfit,
  }) {
    return ChangeNotifierProxyProvider<AuthState, OutfitDetailViewModel>(
      create: (BuildContext context) => OutfitDetailViewModel(outfit: outfit)
        ..getOutfit(context)
        ..getOthers(context),
      update: (_, AuthState state, OutfitDetailViewModel? previous) =>
          previous!..update(state),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  ///
  /// Provide a built ViewModel
  ///
  static OutfitDetailViewModel provide(
    BuildContext context, {
    bool listen = true,
  }) {
    return Provider.of<OutfitDetailViewModel>(context, listen: listen);
  }

  ///
  void update(AuthState state) async {
    user = state.user;
    notifyListeners();
  }

  Set<int> selectedSessions = {}; // store outfit IDs
  Set<int> selectedOccasions = {}; // store outfit IDs
  Set<int> selectedClosets = {}; // store outfit IDs
  Item? selectedCategory;

  void toggleSessions(int id) {
    if (selectedSessions.contains(id)) {
      selectedSessions.remove(id);
    } else {
      selectedSessions.add(id);
    }
    notifyListeners();
  }

  void toggleClosers(int id) {
    if (selectedClosets.contains(id)) {
      selectedClosets.remove(id);
    } else {
      selectedClosets.add(id);
    }
    notifyListeners();
  }

  void toggleOccasions(int id) {
    if (selectedOccasions.contains(id)) {
      selectedOccasions.remove(id);
    } else {
      selectedOccasions.add(id);
    }
    notifyListeners();
  }

  void getOutfit(BuildContext context) async {
    toggleBlocking(block: true, notify: true);
    try {
      final response = await _outfitEndpoint.outfit(outfit!.id!);
      outfit = response.data(Outfit.fromJson);

      selectedOccasions = outfit?.occasions!.map((e) => e.id!).toSet() ?? {};
      selectedSessions = outfit?.seasons!.map((e) => e.id!).toSet() ?? {};
      selectedClosets = outfit?.wardrobes!.map((e) => e.id!).toSet() ?? {};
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

  List<Closet> closets = <Closet>[];
  List<Item> sessions = <Item>[];
  List<Item> occasions = <Item>[];

  void getOthers(BuildContext context) async {
    toggleBlocking(block: true, notify: true);
    try {
      // Use Future.wait to run all API calls in parallel
      final results = await Future.wait([
        _attributesEndpoint.seasons(),
        _attributesEndpoint.occasions(),
        _closetEndpoint.listWardrobes(),
      ]);

      sessions = results[0].manyData(Item.fromJson) ?? [];
      occasions = results[1].manyData(Item.fromJson) ?? [];
      closets = results[2].manyData(Closet.fromJson) ?? [];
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

  void navigateToDetail(BuildContext context, Outfit outfit) {
    NavigationHelper.navigateToOutfitDetail(context, outfit);
  }

  void likeOutfit(BuildContext context) async {
    try {
      EasyLoading.show(status: 'Updating outfit...', indicator: Loader());
      await _outfitEndpoint.update(
        outfit!.id!,
        AddToWardrobeDTO(
          isLiked: true,
          seasons: selectedSessions.toList(),
          occasions: selectedOccasions.toList(),
          wardrobes: selectedClosets.toList(),
        ),
      );
      EasyLoading.showSuccess('Updated successfully 🎉');
      wardrobeEventBus.fire(OutfitUpdateEvent(refresh: true, outfit: outfit));
      if (context.mounted) AutoRouter.of(context).pop();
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

  Future<void> confirmDeleteOutfit(BuildContext context) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text("Delete Outfit"),
          content: const Text("Are you sure you want to delete this outfit?"),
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
      await deleteOutfit(context);
    }
  }

  Future<void> deleteOutfit(BuildContext context) async {
    try {
      EasyLoading.show(status: 'Deleting outfit...', indicator: const Loader());
      await _outfitEndpoint.deleteOutfit(outfit!.id!);

      wardrobeEventBus.fire(OutfitDeleteEvent(refresh: true, outfit: outfit));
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

  void navigateToAddItemScreen(BuildContext context, Wardrobe wardrobe) {
    NavigationHelper.navigateToAddItemScreen(context, wardrobe);
  }
}

class Reason {
  final String key;
  final String value;

  Reason(this.key, this.value);
}
