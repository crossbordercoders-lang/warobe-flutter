import 'package:auto_route/auto_route.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';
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
/// [OutfitListViewModel]
///
class OutfitListViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  OutfitListViewModel({this.closet}) {
    user = authenticationService.user;
  }

  final OutfitEndpoint _outfitEndpoint = OutfitEndpoint();

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  final Closet? closet;

  ///
  User? user;

  ScrollController scrollController = ScrollController();

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<AuthState, OutfitListViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
    Closet? closet,
  }) {
    return ChangeNotifierProxyProvider<AuthState, OutfitListViewModel>(
      create: (BuildContext context) => OutfitListViewModel(closet: closet)
        ..init(context)
        ..getOutfits(context),
      update: (_, AuthState state, OutfitListViewModel? previous) =>
          previous!..update(state),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  ///
  /// Provide a built ViewModel
  ///
  static OutfitListViewModel provide(
    BuildContext context, {
    bool listen = true,
  }) {
    return Provider.of<OutfitListViewModel>(context, listen: listen);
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
    NavigationHelper.navigateToOutfit(context, outfit);
  }

  Future<void> addToCloset(BuildContext context) async {
    if (selectedOutfits.isEmpty) return;
    EasyLoading.show(status: 'Adding outfit(s) to your closet');
    try {
      await _outfitEndpoint.outfitToCloset(
        closet!.id!,
        AddToWardrobeDTO(wardrobes: selectedOutfits.toList()),
      );
      EasyLoading.showSuccess('Outfit(s) added successfully to your closet');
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
}
