import 'package:auto_route/auto_route.dart';
import 'package:dio/dio.dart';
import 'package:event_bus_plus/res/app_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart' show Closet;
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/models/wardrobe.item.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/edit_wardrobe.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/add.item.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/closet.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/error.response.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/events/closet.list.event.dart';
import 'package:wardrobe_flutter/core/events/closet.update.event.dart';
import 'package:wardrobe_flutter/core/events/item.delete.event.dart';
import 'package:wardrobe_flutter/core/events/item.update.event.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';
import 'package:wardrobe_flutter/core/services/ui/dialog.service.dart';
import 'package:wardrobe_flutter/main.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/loader.dart';

class ItemListViewModel extends BlockableViewModel {
  ItemListViewModel({this.closet}) {
    user = authenticationService.user;
  }

  final AddItemEndpoint _addItemEndpoint = AddItemEndpoint();
  final ClosetEndpoint _closetEndpoint = ClosetEndpoint();

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  User? user;

  static ChangeNotifierProxyProvider<AuthState, ItemListViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
    Closet? closet,
  }) {
    return ChangeNotifierProxyProvider<AuthState, ItemListViewModel>(
      create: (BuildContext context) => ItemListViewModel(closet: closet)
        ..init(context)
        ..initEventBus(context)
        ..getItems(context),
      update: (_, AuthState state, ItemListViewModel? previous) =>
          previous!..update(state),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  static ItemListViewModel provide(BuildContext context, {bool listen = true}) {
    return Provider.of<ItemListViewModel>(context, listen: listen);
  }

  void update(AuthState state) async {
    user = state.user;
    notifyListeners();
  }

  // ---------- Categories ----------
  List<Wardrobe> items = <Wardrobe>[];

  var totalPage = 1;
  var currentPage = 1;
  var loading = false;
  var isEmptyOutfits = false;
  ScrollController scrollController = ScrollController();
  final Closet? closet;
  Set<int> selectedItems = {}; // store outfit IDs

  void toggleSelect(int itemId) {
    if (selectedItems.contains(itemId)) {
      selectedItems.remove(itemId);
    } else {
      selectedItems.add(itemId);
    }
    notifyListeners();
  }

  void toggleSelectAll() {
    if (selectedItems.length == items.length) {
      selectedItems.clear();
    } else {
      selectedItems.clear();
      selectedItems.addAll(items.map((e) => e.id!));
    }
    notifyListeners();
  }

  // ---------- Load a specific page (with cache) ----------
  Future<void> getItems(BuildContext context) async {
    totalPage = 1;
    currentPage = 1;
    loading = true;
    toggleBlocking(block: true, notify: true);
    try {
      items.clear();
      final response = await _addItemEndpoint.getItems(null, page: currentPage);
      items = response.manyData(Wardrobe.fromJson) ?? [];
      totalPage = response.meta?.pagination.totalPages ?? 1;

      for (var item in items) {
        item.wardrobes?.forEach((element) {
          if (element.id == closet?.id) {
            selectedItems.add(item.id!);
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
      isEmptyOutfits = items.isEmpty;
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
      final response = await _addItemEndpoint.getItems(null, page: currentPage);
      items.addAll(response.manyData(Wardrobe.fromJson) ?? []);
      totalPage = response.meta?.pagination.totalPages ?? 1;

      for (var item in items) {
        item.wardrobes?.forEach((element) {
          if (element.id == closet?.id) {
            selectedItems.add(item.id!);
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

  void navigateToDetail(BuildContext context, Wardrobe wardrobe) {
    NavigationHelper.navigateToAddItemScreen(context, wardrobe);
  }

  Future<void> addToCloset(BuildContext context) async {
    if (selectedItems.isEmpty) return;
    EasyLoading.show(
      status: 'Adding outfit(s) to your closet',
      indicator: Loader(),
    );
    try {
      final response = await _closetEndpoint.editCloset(
        closet!.id!,
        EditWardrobeDTO(name: closet!.name, items: selectedItems.toList()),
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

  void navigateToCreateItem(BuildContext context) {
    NavigationHelper.navigateToAddItemScreen(context, null);
  }

  void initEventBus(BuildContext context) {
    wardrobeEventBus.on<AppEvent>().listen((event) async {
      if (event is ItemUpdateEvent) {
        if (event.refresh) {
          if (event.wardrobe == null) return;
          if (items.isNotEmpty) {
            final index = items.indexWhere((e) => e.id == event.wardrobe!.id);
            if (index != -1) {
              items[index] = event.wardrobe!;
            }
          }
          notifyListeners();
          wardrobeEventBus.complete(ItemUpdateEvent());
        }
      } else if (event is ItemDeleteEvent) {
        if (event.refresh) {
          if (event.wardrobe == null) return;
          if (items.isNotEmpty) {
            final index = items.indexWhere((e) => e.id == event.wardrobe!.id);
            if (index != -1) {
              items.removeAt(index);
            }
          }
          notifyListeners();
          wardrobeEventBus.complete(ItemDeleteEvent());
        }
      }
    });
  }
}
