import 'package:auto_route/auto_route.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/outfit.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/add_to_wardrobe.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/outfit.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/error.response.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';
import 'package:wardrobe_flutter/core/services/ui/dialog.service.dart';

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
        ..init(context)
        ..getOutfits(context),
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

  final Set<int> selectedOutfits = {}; // store outfit IDs

  void toggleSelect(int outfitId) {
    if (selectedOutfits.contains(outfitId)) {
      selectedOutfits.remove(outfitId);
    } else {
      selectedOutfits.add(outfitId);
    }
    notifyListeners();
  }

  void toggleSelectAll() {
    if (selectedOutfits.length == outfits.length) {
      selectedOutfits.clear();
    } else {
      selectedOutfits.clear();
      selectedOutfits.addAll(outfits.map((e) => e.id!));
    }
    notifyListeners();
  }

  List<Outfit> outfits = <Outfit>[];

  var totalPage = 1;

  var currentPage = 1;

  var loading = false;

  var isEmptyOutfits = false;

  void getOutfits(BuildContext context) async {
    totalPage = 1;
    currentPage = 1;

    toggleBlocking(block: true, notify: true);
    try {
      outfits.clear();
      final response = await _outfitEndpoint.getOutfits(page: currentPage);
      outfits = response.manyData(Outfit.fromJson) ?? [];
      totalPage = response.meta?.pagination.totalPages ?? 1;
    } on DioException catch (e) {
      if (context.mounted && e is ErrorResponse) {
        DialogService.of(
          context,
        ).showError(e.handleErrorResponse() ?? e.message.toString());
      }
    } finally {
      loading = false;
      isEmptyOutfits = outfits.isEmpty;
      toggleBlocking(block: false, notify: true);
    }
  }

  void init(BuildContext context) {}

  void navigateToDetail(BuildContext context, Outfit outfit) {
    NavigationHelper.navigateToOutfitDetail(context, outfit);
  }

  Future<void> addToCloset(BuildContext context) async {
    // if (selectedOutfits.isEmpty) return;
    // EasyLoading.show(status: 'Adding outfit(s) to your closet');
    // try {
    //   final response = await _closetEndpoint.editCloset(
    //     closet!.id!,
    //     EditWardrobeDTO(name: closet!.name, outfits: selectedOutfits.toList()),
    //   );
    //   final updatedCloset = response.data(Closet.fromJson);
    //   EasyLoading.showSuccess('Outfit(s) added successfully to your closet');
    //   wardrobeEventBus.fire(
    //     ClosetUpdateEvent(refresh: true, closet: updatedCloset),
    //   );
    //   wardrobeEventBus.fire(
    //     ClosetListEvent(refresh: true, closet: updatedCloset),
    //   );
    //   if (context.mounted) AutoRouter.of(context).pop();
    // } on DioException catch (e) {
    //   if (context.mounted && e is ErrorResponse) {
    //     DialogService.of(
    //       context,
    //     ).showError(e.handleErrorResponse() ?? e.message.toString());
    //   }
    // } finally {
    //   EasyLoading.dismiss();
    // }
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
      EasyLoading.show(status: 'Submitting feedback...');
      await _outfitEndpoint.update(
        outfit!.id!,
        AddToWardrobeDTO(isLiked: false, review: reason),
      );
      EasyLoading.showSuccess('Feedback submitted 🎉');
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
}

class Reason {
  final String key;
  final String value;

  Reason(this.key, this.value);
}
