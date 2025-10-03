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
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/edit_wardrobe.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/closet.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/outfit.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/error.response.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/events/closet.list.event.dart';
import 'package:wardrobe_flutter/core/events/closet.update.event.dart';
import 'package:wardrobe_flutter/core/events/outfit.delete.event.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';
import 'package:wardrobe_flutter/core/services/ui/dialog.service.dart';
import 'package:wardrobe_flutter/main.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/loader.dart';

///
/// [OutfitSheetListViewModel]
///
class OutfitSheetListViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  OutfitSheetListViewModel({this.closet}) {
    user = authenticationService.user;
  }

  final OutfitEndpoint _outfitEndpoint = OutfitEndpoint();
  final ClosetEndpoint _closetEndpoint = ClosetEndpoint();

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  final Closet? closet;

  ///
  User? user;

  ScrollController scrollController = ScrollController();

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<AuthState, OutfitSheetListViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
    Closet? closet,
  }) {
    return ChangeNotifierProxyProvider<AuthState, OutfitSheetListViewModel>(
      create: (BuildContext context) => OutfitSheetListViewModel(closet: closet)
        ..init(context)
        ..initEvents(context)
        ..getOutfits(context),
      update: (_, AuthState state, OutfitSheetListViewModel? previous) =>
          previous!..update(state),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  ///
  /// Provide a built ViewModel
  ///
  static OutfitSheetListViewModel provide(
    BuildContext context, {
    bool listen = true,
  }) {
    return Provider.of<OutfitSheetListViewModel>(context, listen: listen);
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
    loading = true;

    toggleBlocking(block: true, notify: true);
    try {
      outfits.clear();
      final response = await _outfitEndpoint.getOutfits(page: currentPage);
      outfits = response.manyData(Outfit.fromJson) ?? [];
      totalPage = response.meta?.pagination.totalPages ?? 1;
      for (var outfit in outfits) {
        outfit.wardrobes?.forEach((element) {
          if (element.id == closet?.id) {
            selectedOutfits.add(outfit.id!);
          }
        });
      }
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

  void init(BuildContext context) {
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 200) {
        if (!loading && currentPage < totalPage) {
          loading = true;
          currentPage++;
          loadMore(context);
        }
      }
    });
  }

  void loadMore(BuildContext context) async {
    toggleBlocking(block: true, notify: true);
    try {
      final response = await _outfitEndpoint.getOutfits(page: currentPage);
      outfits.addAll(response.manyData(Outfit.fromJson) ?? []);
      totalPage = response.meta?.pagination.totalPages ?? 1;
      for (var outfit in outfits) {
        outfit.wardrobes?.forEach((element) {
          if (element.id == closet?.id) {
            selectedOutfits.add(outfit.id!);
          }
        });
      }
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

  void navigateToDetail(BuildContext context, Outfit outfit) {
    NavigationHelper.navigateToOutfitDetail(context, outfit);
  }

  Future<void> addToCloset(BuildContext context) async {
    if (selectedOutfits.isEmpty) return;
    EasyLoading.show(
      status: 'Adding outfit(s) to your closet',
      indicator: Loader(),
    );
    try {
      final response = await _closetEndpoint.editCloset(
        closet!.id!,
        EditWardrobeDTO(name: closet!.name, outfits: selectedOutfits.toList()),
      );
      final updatedCloset = response.data(Closet.fromJson);
      EasyLoading.showSuccess('Outfit(s) added successfully to your closet');
      wardrobeEventBus.fire(
        ClosetUpdateEvent(refresh: true, closet: updatedCloset),
      );
      wardrobeEventBus.fire(
        ClosetListEvent(refresh: true, closet: updatedCloset),
      );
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
              child: const Text(
                "Cancel",
                style: TextStyle(
                  fontFamily: "PlaywriteUSModern",
                  color: Colors.black,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                String outfitName = controller.text.trim();
                if (outfitName.isNotEmpty) {
                  Navigator.pop(context, outfitName); // dismiss dialog
                }
              },
              child: const Text(
                "Create",
                style: TextStyle(
                  fontFamily: "PlaywriteUSModern",
                  color: Colors.black,
                ),
              ),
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

  void initEvents(BuildContext context) {
    wardrobeEventBus.on<AppEvent>().listen((event) async {
      if (event is OutfitDeleteEvent) {
        if (event.refresh) {
          final index = outfits.indexWhere((e) => e.id == event.outfit?.id);
          if (index != -1) {
            outfits.removeAt(index);
          }
          notifyListeners();
          wardrobeEventBus.complete(OutfitDeleteEvent());
        }
      }
    });
  }
}
