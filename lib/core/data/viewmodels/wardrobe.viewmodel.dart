import 'package:dio/dio.dart';
import 'package:event_bus_plus/res/app_event.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/item.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/models/wardrobe.item.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/add.item.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/categories.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/error.response.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/events/item.delete.event.dart';
import 'package:wardrobe_flutter/core/events/item.update.event.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';
import 'package:wardrobe_flutter/core/services/ui/dialog.service.dart';
import 'package:wardrobe_flutter/main.dart';

class WardrobeViewModel extends BlockableViewModel {
  WardrobeViewModel() {
    user = authenticationService.user;
  }

  final CategoriesEndpoint _categoriesEndpoint = CategoriesEndpoint();
  final AddItemEndpoint _addItemEndpoint = AddItemEndpoint();

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  User? user;

  static ChangeNotifierProxyProvider<AuthState, WardrobeViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
  }) {
    return ChangeNotifierProxyProvider<AuthState, WardrobeViewModel>(
      create: (BuildContext context) => WardrobeViewModel()
        ..init(context)
        ..initEventBus(context)
        ..getCategories(context),
      update: (_, AuthState state, WardrobeViewModel? previous) =>
          previous!..update(state),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  static WardrobeViewModel provide(BuildContext context, {bool listen = true}) {
    return Provider.of<WardrobeViewModel>(context, listen: listen);
  }

  void update(AuthState state) async {
    user = state.user;
    notifyListeners();
  }

  // ---------- Categories ----------
  List<Item> categories = <Item>[];

  // ---------- Per-category state + cache ----------
  final Map<int, _CategoryState> _cat = {}; // key = categoryId

  _CategoryState _stateFor(int categoryId) =>
      _cat.putIfAbsent(categoryId, () => _CategoryState());

  bool _isExpired(_CategoryState s) =>
      DateTime.now().difference(s.timestamp).inMinutes >= 1;

  // ---------- Load categories then first tab’s data ----------
  Future<void> getCategories(BuildContext context, {bool force = false}) async {
    toggleBlocking(block: true, notify: true);
    try {
      final response = await _categoriesEndpoint.categories();
      categories = response.manyData(Item.fromJson) ?? [];
    } on DioException catch (e) {
      if (context.mounted && e is ErrorResponse) {
        DialogService.of(
          context,
        ).showError(e.handleErrorResponse() ?? e.message.toString());
      }
    } finally {
      toggleBlocking(block: false, notify: true);
    }

    // ✅ Always ensure "All" category is first
    categories.insert(0, Item(id: 0, name: "All"));

    notifyListeners(); // important so TabController sees new length

    if (categories.isNotEmpty) {
      // Preload first tab
      await loadItems(categories.first, page: 1, force: force);
    }
  }

  // ---------- Public getters ----------
  List<Wardrobe> getItems(Item category) {
    final s = _stateFor(category.id!);
    if (s.itemsByPage.isEmpty) return [];
    final pages = s.itemsByPage.keys.toList()..sort();
    return pages.expand((p) => s.itemsByPage[p] ?? const <Wardrobe>[]).toList();
  }

  bool isLoading(Item category) => _stateFor(category.id!).loading;

  int currentPage(Item category) => _stateFor(category.id!).currentPage;

  int totalPages(Item category) => _stateFor(category.id!).totalPages;

  bool hasMore(Item category) =>
      currentPage(category) < totalPages(category) && !isLoading(category);

  // ---------- Load a specific page (with cache) ----------
  Future<void> loadItems(
    Item category, {
    int page = 1,
    bool force = false,
  }) async {
    final int categoryId = category.id ?? 0;
    final s = _stateFor(categoryId);

    // Cache hit (valid for 1 minute, and the requested page exists)
    if (!force && !_isExpired(s) && s.itemsByPage.containsKey(page)) {
      return;
    }

    if (s.loading) return;

    s.loading = true;
    notifyListeners();

    try {
      final response = await _addItemEndpoint.getItems(
        categoryId == 0 ? null : categoryId,
        page: page,
      );

      final List<Wardrobe> items =
          response.manyData(Wardrobe.fromJson) ?? <Wardrobe>[];

      // read total pages safely
      final int fetchedTotalPages = response.meta?.pagination.totalPages ?? 1;

      // cache & state update
      s.itemsByPage[page] = items;
      s.timestamp = DateTime.now();
      s.totalPages = fetchedTotalPages;
      if (page > s.currentPage) s.currentPage = page;
    } on DioException catch (_) {
      // Optional: surface errors via DialogService if desired
    } finally {
      s.loading = false;
      notifyListeners();
    }
  }

  // ---------- Load next page if available ----------
  Future<void> loadMore(Item category) async {
    final s = _stateFor(category.id!);
    if (s.loading) return;
    if (s.currentPage >= s.totalPages) return;

    final next = s.currentPage + 1;
    await loadItems(category, page: next);
  }

  // Optional: force refresh one category (clears cache)
  Future<void> refreshCategory(Item category) async {
    final s = _stateFor(category.id!);
    s.itemsByPage.clear();
    s.currentPage = 0;
    s.totalPages = 1;
    s.timestamp = DateTime.fromMillisecondsSinceEpoch(0);
    await loadItems(category, page: 1, force: true);
  }

  // ---------- Init ----------
  final ScrollController scrollController =
      ScrollController(); // unused globally (kept for compatibility)
  void init(BuildContext context) {
    scrollController.addListener(() {});
  }

  void navigateToDetail(BuildContext context, Wardrobe wardrobe) {
    NavigationHelper.navigateToAddItemScreen(context, wardrobe);
  }

  void navigateToAddItems(BuildContext context) async {
    dynamic result = await NavigationHelper.navigateToAddItemScreen(
      context,
      null,
    );
    if (result != null && result is bool) {
      if (result && context.mounted) {
        getCategories(context, force: true);
      }
    }
  }

  void initEventBus(BuildContext context) {
    wardrobeEventBus.on<AppEvent>().listen((event) async {
      if (event is ItemUpdateEvent) {
        if (event.refresh) {
          if (event.wardrobe == null) return;

          final category = event.wardrobe!.category!;

          updateState(Item(id: 0, name: "All"), event.wardrobe); // all category
          updateState(category, event.wardrobe); // actual category

          notifyListeners();
          wardrobeEventBus.complete(ItemUpdateEvent());
        }
      } else if (event is ItemDeleteEvent) {
        if (event.refresh) {
          if (event.wardrobe == null) return;

          final category = event.wardrobe!.category!;

          deleteState(Item(id: 0, name: "All"), event.wardrobe); // all category
          deleteState(category, event.wardrobe); // actual category

          notifyListeners();
          wardrobeEventBus.complete(ItemDeleteEvent());
        }
      }
    });
  }

  void updateState(Item category, Wardrobe? wardrobe) {
    final state = _stateFor(category.id!);

    final items = getItems(category);
    final page = currentPage(category);
    final fetchedTotalPages = totalPages(category);

    if (items.isNotEmpty) {
      final index = items.indexWhere((e) => e.id == wardrobe!.id);
      if (index != -1) {
        items[index] = wardrobe!;
      }
    }

    // cache & state update
    state.itemsByPage[page] = items;
    state.timestamp = DateTime.now();
    state.totalPages = fetchedTotalPages;
    state.loading = false;
    if (page > state.currentPage) state.currentPage = page;
  }

  void deleteState(Item category, Wardrobe? wardrobe) {
    final state = _stateFor(category.id!);

    final items = getItems(category);
    final page = currentPage(category);
    final fetchedTotalPages = totalPages(category);

    if (items.isNotEmpty) {
      final index = items.indexWhere((e) => e.id == wardrobe!.id);
      if (index != -1) {
        items.removeAt(index);
      }
    }

    // cache & state update
    state.itemsByPage[page] = items;
    state.timestamp = DateTime.now();
    state.totalPages = fetchedTotalPages;
    state.loading = false;
    if (page > state.currentPage) state.currentPage = page;
  }
}

class _CategoryState {
  final Map<int, List<Wardrobe>> itemsByPage = {};
  DateTime timestamp = DateTime.fromMillisecondsSinceEpoch(0);
  int currentPage = 1;
  int totalPages = 1;
  bool loading = false;
}
