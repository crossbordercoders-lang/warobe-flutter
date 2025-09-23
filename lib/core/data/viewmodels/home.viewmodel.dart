import 'package:dio/dio.dart';
import 'package:event_bus_plus/res/app_event.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/consts/app.screen.codes.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';
import 'package:wardrobe_flutter/core/data/models/outfit.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/closet.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/outfit.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/user.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/error.response.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/main.viewmodel.dart';
import 'package:wardrobe_flutter/core/events/closet.delete.event.dart';
import 'package:wardrobe_flutter/core/events/closet.list.event.dart';
import 'package:wardrobe_flutter/core/events/outfit.delete.event.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';
import 'package:wardrobe_flutter/core/services/ui/dialog.service.dart';
import 'package:wardrobe_flutter/main.dart';
import 'package:wardrobe_flutter/ui/screens/wrapper/global.wrapper.dart';

///
/// [HomeViewModel]
///
class HomeViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  HomeViewModel() {
    user = authenticationService.user;
  }

  UserEndpoint userEndpoint = UserEndpoint();
  final OutfitEndpoint _outfitEndpoint = OutfitEndpoint();
  final ClosetEndpoint _closetEndpoint = ClosetEndpoint();

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  ///
  User? user;

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<MainViewModel, HomeViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
  }) {
    return ChangeNotifierProxyProvider<MainViewModel, HomeViewModel>(
      create: (BuildContext context) => HomeViewModel()
        ..getHome(context)
        ..initEventBus(context),
      update: (_, MainViewModel state, HomeViewModel? previous) =>
          previous!..update(state),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  ///
  /// Provide a built ViewModel
  ///
  static HomeViewModel provide(BuildContext context, {bool listen = true}) {
    return Provider.of<HomeViewModel>(context, listen: listen);
  }

  ///
  void update(MainViewModel state) {
    user = state.user;
    notifyListeners();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FloatingTextController.textNotifier.value = AppScreenCodes.hme001;
    });
  }

  List<Outfit> outfits = <Outfit>[];
  List<Closet> closets = <Closet>[];

  final List<String> outfitAssets = [
    'assets/home/top.png',
    'assets/home/bottom.png',
    'assets/home/shoe.png',
    'assets/home/cap.png',
  ];

  bool loading = false;

  void getHome(BuildContext context) async {
    loading = true;
    toggleBlocking(block: true, notify: true);

    try {
      // Use Future.wait to run all API calls in parallel
      final results = await Future.wait([
        _outfitEndpoint.getOutfits(page: 1, perPage: 4),
        _closetEndpoint.getClosets(page: 1, perPage: 3),
      ]);

      outfits = results[0].manyData(Outfit.fromJson) ?? [];
      closets = results[1].manyData(Closet.fromJson) ?? [];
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

  void navigateToClosetDetail(BuildContext context, Closet closet) {
    NavigationHelper.navigateToClosetDetail(context, closet);
  }

  void navigateToOutfitDetail(BuildContext context, Outfit outfit) {
    NavigationHelper.navigateToOutfitDetail(context, outfit);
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

  void initEventBus(BuildContext context) async {
    wardrobeEventBus.on<AppEvent>().listen((event) async {
      if (event is ClosetListEvent) {
        if (event.refresh) {}
      } else if (event is ClosetDeleteEvent) {
        if (event.refresh) {
          wardrobeEventBus.complete(ClosetDeleteEvent());
          if (context.mounted) await getClosets(context);
        }
      } else if (event is OutfitDeleteEvent) {
        if (event.refresh) {
          wardrobeEventBus.complete(OutfitDeleteEvent());
          if (context.mounted) await getOutfits(context);
        }
      }
    });
  }

  Future<void> getClosets(BuildContext context) async {
    try {
      final results = await Future.wait([
        _closetEndpoint.getClosets(page: 1, perPage: 3),
      ]);
      closets = results[0].manyData(Closet.fromJson) ?? [];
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

  Future<void> getOutfits(BuildContext context) async {
    try {
      final results = await Future.wait([
        _outfitEndpoint.getOutfits(page: 1, perPage: 4),
      ]);
      outfits = results[0].manyData(Outfit.fromJson) ?? [];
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
}
