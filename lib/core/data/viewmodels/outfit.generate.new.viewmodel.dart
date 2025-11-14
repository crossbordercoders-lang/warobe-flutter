import 'dart:collection';
import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/app/kernel/application.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/storage.interface.dart';
import 'package:wardrobe_flutter/core/data/models/item.dart';
import 'package:wardrobe_flutter/core/data/models/outfit.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/models/wardrobe.item.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/outfit/outfit.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/add.item.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/categories.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/outfit.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/data.response.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/error.response.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';
import 'package:wardrobe_flutter/core/services/ui/dialog.service.dart';
import 'package:wardrobe_flutter/ui/screens/outfit/my.outfits.screen.dart';

///
/// [OutfitGenerateNewViewModel]
///
class OutfitGenerateNewViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  OutfitGenerateNewViewModel() {
    user = authenticationService.user;
  }

  final CategoriesEndpoint _categoriesEndpoint = CategoriesEndpoint();
  final AddItemEndpoint _addItemEndpoint = AddItemEndpoint();
  final OutfitEndpoint _outfitEndpoint = OutfitEndpoint();

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  final SharedPreferences _sharedPreferences = injector<SharedPreferences>();

  ScrollController gridController = ScrollController();

  ///
  User? user;

  // For animations
  AnimationInfo? currentAnimation;

  // Private fields
  int? _selectedCategory;
  final List<Wardrobe> _selectedItems = [];
  final Map<int, GlobalKey> _itemKeys = {};
  final GlobalKey _centralAreaKey = GlobalKey();

  // ✅ Public getters
  int? get selectedCategory => _selectedCategory;

  List<Wardrobe> get selectedItems => _selectedItems;

  List<Item> get selectedOccasions => _selectedItems.distinctOccasions;

  Map<int, GlobalKey> get itemKeys => _itemKeys;

  GlobalKey get centralAreaKey => _centralAreaKey;

  bool _isCreatingOutfit = false;

  bool get isCreatingOutfit => _isCreatingOutfit;

  final StorageInterface _localStorage = injector<StorageInterface>();

  Item? get selectedSuggestion => _selectedSuggestion;

  Item? _selectedSuggestion;

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<AuthState, OutfitGenerateNewViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
  }) {
    return ChangeNotifierProxyProvider<AuthState, OutfitGenerateNewViewModel>(
      create: (BuildContext context) => OutfitGenerateNewViewModel()
        ..initTutorial(context)
        ..init(context)
        ..getCategories(context),
      update: (_, AuthState state, OutfitGenerateNewViewModel? previous) =>
          previous!..update(state),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  ///
  /// Provide a built ViewModel
  ///
  static OutfitGenerateNewViewModel provide(
    BuildContext context, {
    bool listen = true,
  }) {
    return Provider.of<OutfitGenerateNewViewModel>(context, listen: listen);
  }

  ///
  void update(AuthState state) async {
    user = state.user;
    notifyListeners();
  }

  final GlobalKey<ScaffoldMessengerState> scaffoldKey =
      GlobalKey<ScaffoldMessengerState>();

  void handleLogout(BuildContext context) async {
    await AuthenticationService.injected().logout(context, (p0) {
      if (p0) NavigationHelper.navigateToLogin(context);
    });
  }

  List<Item> categories = <Item>[];

  void getCategories(BuildContext context) async {
    toggleBlocking(block: true, notify: true);
    try {
      final response = await _categoriesEndpoint.categories();
      categories = response.manyData(Item.fromJson) ?? [];

      /**
       * add items based on category
       */
      for (var e in categories) {
        clothingData[e.id!] = [];
      }

      /**
       * first category selected by default
       */
      _selectedCategory = clothingData.keys.first;
    } on DioException catch (e) {
      if (context.mounted && e is ErrorResponse) {
        DialogService.of(
          context,
        ).showError(e.handleErrorResponse() ?? e.message.toString());
      }
    } finally {
      toggleBlocking(block: false, notify: true);
    }

    if (_selectedCategory != null && context.mounted) {
      await fetchItemsByCategory(_selectedCategory!, context);
    }

    final tutorialVisited =
        _sharedPreferences.getBool('tutorial_visited') ?? false;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!tutorialVisited) tutorialCoachMark.show(context: context);
    });
  }

  final Map<int, List<Wardrobe>> clothingData = <int, List<Wardrobe>>{};

  // Method to handle category selection
  void onCategorySelected(int category, BuildContext context) async {
    _selectedCategory = category;
    notifyListeners();

    await fetchItemsByCategory(category, context);
  }

  final HashMap<int, bool> usedInOutfitMap = HashMap<int, bool>();

  // Method to handle item selection/deselection
  void onItemTapped(Wardrobe item, BuildContext context) async {
    if (_selectedItems.any((selected) => selected.id == item.id)) {
      _selectedItems.removeWhere((selected) => selected.id == item.id);
    } else {
      if (_selectedItems.length < 10) {
        bool? addAgain = true;

        bool alertShown = usedInOutfitMap[item.id] ?? false;
        if (item.usedInOutfit == true && alertShown == false) {
          final result = await alreadyUsed(context);
          addAgain = result;
        }
        usedInOutfitMap[item.id!] = addAgain ?? false;
        notifyListeners();

        if (addAgain == null || addAgain == false) return;

        _startFlyAnimation(item);
      } else {
        if (context.mounted) {
          DialogService.of(
            context,
          ).showInfo("You can select a maximum of 10 items.");
        }
      }
    }

    notifyListeners();

    // Scroll when a new item is added
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (gridController.hasClients) {
        gridController.animateTo(
          gridController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _startFlyAnimation(Wardrobe item) {
    final RenderBox? startBox =
        _itemKeys[item.id]?.currentContext?.findRenderObject() as RenderBox?;
    final RenderBox? centralBox =
        _centralAreaKey.currentContext?.findRenderObject() as RenderBox?;

    if (startBox == null || centralBox == null) return;

    final startPosition = startBox.localToGlobal(Offset.zero);
    final centralPosition = centralBox.localToGlobal(Offset.zero);
    final centralSize = centralBox.size;

    final startRect = Rect.fromLTWH(
      startPosition.dx,
      startPosition.dy,
      startBox.size.width,
      startBox.size.height,
    );

    // Calculate card dimensions based on central area size
    final double cardWidth = centralSize.width * 0.7;
    final double cardHeight = centralSize.height * 0.85;

    // Calculate center position for the card in PageView
    final double endX =
        centralPosition.dx + (centralSize.width / 2) - (cardWidth / 2);
    final double endY =
        centralPosition.dy + (centralSize.height / 2) - (cardHeight / 2);

    final endRect = Rect.fromLTWH(endX, endY, cardWidth, cardHeight);

    /**
     * Update item and notify
     */
    currentAnimation = AnimationInfo(
      item: item,
      startRect: startRect,
      endRect: endRect,
    );

    // Temporarily add item to calculate its end position correctly
    _selectedItems.add(item);
    notifyListeners();

    // After animation, clear the animation object
    Future.delayed(const Duration(milliseconds: 500), () {
      currentAnimation = null;
      notifyListeners();
    });
  }

  Future<void> fetchItemsByCategory(
    int selectedCategory,
    BuildContext context,
  ) async {
    // toggleBlocking(block: true, notify: true);
    try {
      final response = await _addItemEndpoint.getItems(selectedCategory);
      final wardrobeItems = response.manyData(Wardrobe.fromJson) ?? [];

      /**
       * add items based on category
       */
      clothingData[selectedCategory] = wardrobeItems;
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

  void generateOutfit(BuildContext context) async {
    if (_selectedSuggestion == null) {
      DialogService.of(context).showError('Please choose one outfit style !');
    } else {
      _isCreatingOutfit = true;
      notifyListeners();

      final items = selectedItems.map((e) => e.id!).toList();

      try {
        final DataResponse response = await _outfitEndpoint.outfits(
          OutfitDTO(name: '${selectedSuggestion?.name}', items: items),
        );
        final outfit = response.data(Outfit.fromJson);
        if (context.mounted && outfit != null) {
          NavigationHelper.navigateToOutfitPopAndPush(context, outfit);
        }
      } on DioException catch (e) {
        if (context.mounted && e is ErrorResponse) {
          DialogService.of(
            context,
          ).showError(e.handleErrorResponse() ?? e.message.toString());
        }
      } finally {
        _isCreatingOutfit = false;
        notifyListeners();
      }
    }
  }

  bool getEssential() {
    // Get required category IDs
    final requiredCategoryIds = categories
        .where((cat) => cat.isRequired == true)
        .map((cat) => cat.id)
        .whereType<int>()
        .toList();

    // Count how many items are selected per category
    final Map<int, int> categoryCounts = {};
    for (final item in selectedItems) {
      final id = item.category?.id;
      if (id != null) {
        categoryCounts[id] = (categoryCounts[id] ?? 0) + 1;
      }
    }

    // Check that each required category has at least 2 items
    final allRequiredSatisfied = requiredCategoryIds.every(
      (reqId) => (categoryCounts[reqId] ?? 0) >= 2,
    );

    return allRequiredSatisfied;
  }

  void removeItem(Wardrobe item) {
    selectedItems.remove(item);
    notifyListeners();
  }

  bool isFirstTimeTutorial = false;
  bool isInfoVisible = false;

  void init(BuildContext context) async {
    isFirstTimeTutorial =
        await _localStorage.retrieveBool('outfit-gen-info') ?? false;
    notifyListeners();
  }

  void updateIsFirstTimeTutorial() async {
    isInfoVisible = isFirstTimeTutorial == false ? false : !isInfoVisible;
    isFirstTimeTutorial = true;
    notifyListeners();
    Future.delayed(const Duration(seconds: 1), () async {
      await _localStorage.save('outfit-gen-info', true);
    });
  }

  void displayInfo() {
    isInfoVisible = !isInfoVisible;
    notifyListeners();
  }

  void updateSuggestion(Item occasion) {
    _selectedSuggestion = occasion;
    notifyListeners();
  }

  Future<bool?> alreadyUsed(BuildContext context) async {
    return await showDialog<bool>(
      context: context,
      barrierDismissible: false, // user must tap a button
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(Application().parameters.appName ?? 'waRobe'),
          content: const Text(
            "The selected item is already part of an existing outfit. Would you like to add it once more?",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(false); // return false
              },
              child: const Text("No"),
            ),
            TextButton(
              onPressed: () async {
                Navigator.of(dialogContext).pop(true); // return false
              },
              child: const Text("Yes"),
            ),
          ],
        );
      },
    );
  }

  late TutorialCoachMark tutorialCoachMark;

  // Keys for tutorial highlights
  final GlobalKey keyCategories = GlobalKey();
  final GlobalKey keySuggestions = GlobalKey();
  final GlobalKey keyCentralDisplay = GlobalKey();
  final GlobalKey keyWardrobe = GlobalKey();
  final GlobalKey keyCredits = GlobalKey();
  final GlobalKey keySaveOutfits = GlobalKey();

  void initTutorial(BuildContext context) {
    tutorialCoachMark = TutorialCoachMark(
      targets: _createTargets(),
      textSkip: "SKIP",
      paddingFocus: 0,
      opacityShadow: 0.6,
      showSkipInLastTarget: true,
      skipWidget: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: TextButton(
          onPressed: () {
            tutorialCoachMark.finish();
          },
          child: Text(
            "Skip",
            style: TextStyle(color: Colors.white, fontSize: 14),
          ),
        ),
      ),
      onFinish: () async {
        await _sharedPreferences.setBool('tutorial_visited', true);
      },
    );
  }

  List<TargetFocus> _createTargets() {
    return [
      TargetFocus(
        identify: "Categories",
        keyTarget: keyCategories,
        shape: ShapeLightFocus.RRect,
        radius: 12,
        contents: [
          TargetContent(
            child: Text(
              "Select a category to start building your outfit.",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ],
      ),
      TargetFocus(
        identify: "Wardrobe",
        keyTarget: keyWardrobe,
        shape: ShapeLightFocus.RRect,
        contents: [
          TargetContent(
            align: ContentAlign.bottom,
            child: Text(
              "1. Check out the items you’ve got in your wardrobe !\n\n"
              "2. Items with a border have already been used in an outfit.",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ],
      ),
      TargetFocus(
        identify: "CentralDisplay",
        keyTarget: keyCentralDisplay,
        shape: ShapeLightFocus.Circle,
        contents: [
          TargetContent(
            child: Text(
              "All items you’ve picked for your outfit appear here.",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ],
      ),
      TargetFocus(
        identify: "Suggestions",
        keyTarget: keySuggestions,
        shape: ShapeLightFocus.RRect,
        contents: [
          TargetContent(
            align: ContentAlign.top,
            child: Text(
              "Pick your outfit style here.",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ],
      ),
      TargetFocus(
        identify: "Credits",
        keyTarget: keyCredits,
        shape: ShapeLightFocus.RRect,
        contents: [
          TargetContent(
            align: ContentAlign.top,
            child: Text(
              "This shows how many credits you currently have.",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ],
      ),
      TargetFocus(
        identify: "SaveOutfits",
        keyTarget: keySaveOutfits,
        shape: ShapeLightFocus.RRect,
        radius: 20,
        contents: [
          TargetContent(
            align: ContentAlign.top,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: TextButton(
                    onPressed: () {
                      tutorialCoachMark.finish();
                    },
                    child: Text(
                      "Skip",
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "Check out the outfits that have been generated so far.",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ],
            ),
          ),
        ],
      ),
    ];
  }

  void displayTutorial(BuildContext context) {
    tutorialCoachMark.show(context: context);
  }

  @override
  void dispose() {
    tutorialCoachMark.finish();
    super.dispose();
  }

  void navigateChooser(BuildContext context) {
    NavigationHelper.navigateChooser(context);
  }

  void navigateToCredits(BuildContext context) {
    NavigationHelper.navigateToMyCredits(context);
  }

  void openSavedOutfits(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.35),
      builder: (_) {
        final height = MediaQuery.of(context).size.height * 0.95;

        return SizedBox(
          height: height,
          child: MyOutfitScreen(isBottomSheet: true),
        );
      },
    );
  }
}

// A helper class to hold information for the animation
class AnimationInfo {
  final Wardrobe item;
  final Rect startRect;
  final Rect endRect;

  AnimationInfo({
    required this.item,
    required this.startRect,
    required this.endRect,
  });
}
