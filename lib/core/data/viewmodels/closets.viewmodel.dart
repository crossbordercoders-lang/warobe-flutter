import 'package:dio/dio.dart';
import 'package:event_bus_plus/event_bus_plus.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/consts/app.screen.codes.dart';
import 'package:wardrobe_flutter/core/data/models/closet.image.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/closet.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/error.response.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/events/closet.delete.event.dart';
import 'package:wardrobe_flutter/core/events/closet.list.event.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';
import 'package:wardrobe_flutter/core/services/ui/dialog.service.dart';
import 'package:wardrobe_flutter/main.dart';
import 'package:wardrobe_flutter/ui/screens/wrapper/global.wrapper.dart';

///
/// [ClosetsViewModel]
///
class ClosetsViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  ClosetsViewModel() {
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
  static ChangeNotifierProxyProvider<AuthState, ClosetsViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
  }) {
    return ChangeNotifierProxyProvider<AuthState, ClosetsViewModel>(
      create: (BuildContext context) => ClosetsViewModel()
        ..init(context)
        ..initEventBus(context)
        ..getMyClosets(context),
      update: (_, AuthState state, ClosetsViewModel? previous) =>
          previous!..update(state),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  ///
  /// Provide a built ViewModel
  ///
  static ClosetsViewModel provide(BuildContext context, {bool listen = true}) {
    return Provider.of<ClosetsViewModel>(context, listen: listen);
  }

  ///
  void update(AuthState state) {
    user = state.user;
    notifyListeners();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FloatingTextController.textNotifier.value = AppScreenCodes.hme001;
    });
  }

  List<Closet> closets = <Closet>[];

  var totalPage = 1;

  var currentPage = 1;

  var loading = false;

  void getMyClosets(BuildContext context) async {
    closets = [];
    currentPage = 1;
    loading = true;
    toggleBlocking(block: true, notify: true);
    try {
      final response = await _closetEndpoint.getHomeClosets(page: currentPage);
      final items = response.manyData(Closet.fromJson) ?? [];
      closets.addAll(
        items.map((e) {
          final list = <ClosetImage>[];
          for (var element in e.outfits ?? []) {
            list.add(
              ClosetImage(
                element.id,
                element.name,
                'outfit',
                element.ai?.original,
              ),
            );
          }
          for (var element in e.items ?? []) {
            list.add(
              ClosetImage(
                element.id,
                element.name,
                'item',
                element.images?.original,
              ),
            );
          }
          e.closetImages = list;
          return e;
        }).toList(),
      );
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
      final response = await _closetEndpoint.getHomeClosets(page: currentPage);
      final items = response.manyData(Closet.fromJson) ?? [];
      closets.addAll(
        items.map((e) {
          final list = <ClosetImage>[];
          for (var element in e.outfits ?? []) {
            list.add(
              ClosetImage(
                element.id,
                element.name,
                'outfit',
                element.ai?.original,
              ),
            );
          }
          for (var element in e.items ?? []) {
            list.add(
              ClosetImage(
                element.id,
                element.name,
                'item',
                element.images?.original,
              ),
            );
          }
          e.closetImages = list;
          return e;
        }).toList(),
      );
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

  void initEventBus(BuildContext context) {
    wardrobeEventBus.on<AppEvent>().listen((event) async {
      if (event is ClosetListEvent) {
        if (event.refresh) {
          if (event.isNew && context.mounted) {
            getMyClosets(context);
            wardrobeEventBus.complete(ClosetListEvent());
            return;
          }

          if (context.mounted) {
            final updatedCloset = closets.cast<Closet?>().firstWhere(
              (element) => element?.id == event.closet?.id,
              orElse: () => null,
            );
            if (updatedCloset != null) {
              final index = closets.indexOf(updatedCloset);
              if (event.closet != null) {
                final e = event.closet!;
                final list = <ClosetImage>[];
                for (var element in e.outfits ?? []) {
                  list.add(
                    ClosetImage(
                      element.id,
                      element.name,
                      'outfit',
                      element.ai?.original,
                    ),
                  );
                }
                for (var element in e.items ?? []) {
                  list.add(
                    ClosetImage(
                      element.id,
                      element.name,
                      'item',
                      element.images?.original,
                    ),
                  );
                }
                e.closetImages = list;
                closets[index] = e;
              }
            }
            notifyListeners();
            wardrobeEventBus.complete(ClosetListEvent());
          }
        }
      } else if (event is ClosetDeleteEvent) {
        if (event.refresh) {
          final closet = closets.cast<Closet?>().firstWhere(
            (element) => element?.id == event.closet?.id,
            orElse: () => null,
          );
          if (closet != null) {
            final index = closets.indexOf(closet);
            closets.removeAt(index);
            notifyListeners();
            wardrobeEventBus.complete(ClosetDeleteEvent());
          }
        }
      }
    });
  }

  void navigateToCreateCloset(BuildContext context) {
    NavigationHelper.navigateToCreateCloset(context, null);
  }
}
