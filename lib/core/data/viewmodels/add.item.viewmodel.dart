import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';
import 'package:wardrobe_flutter/core/data/models/item.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/models/wardrobe.item.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/item/add.item.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/item/add.item.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/add.item.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/categories.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/closet.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/data.response.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/error.response.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';
import 'package:wardrobe_flutter/core/services/ui/dialog.service.dart';

///
/// [AddItemViewModel]
///
class AddItemViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  AddItemViewModel() {
    user = authenticationService.user;
  }

  final AddItemEndpoint _addItemEndpoint = AddItemEndpoint();
  final CategoriesEndpoint _categoriesEndpoint = CategoriesEndpoint();
  final ClosetEndpoint _closetEndpoint = ClosetEndpoint();

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  ///
  User? user;

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<AuthState, AddItemViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
  }) {
    return ChangeNotifierProxyProvider<AuthState, AddItemViewModel>(
      create: (BuildContext context) => AddItemViewModel()..init(context),
      update: (_, AuthState state, AddItemViewModel? previous) =>
          previous!..update(state),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  ///
  /// Provide a built ViewModel
  ///
  static AddItemViewModel provide(BuildContext context, {bool listen = true}) {
    return Provider.of<AddItemViewModel>(context, listen: listen);
  }

  ///
  void update(AuthState state) async {
    user = state.user;
    notifyListeners();
  }

  List<AddItem> items = <AddItem>[];
  List<Item> categories = <Item>[];
  List<Closet> closets = <Closet>[];

  Item? category;
  List<Closet> selectedClosets = <Closet>[];

  // List<Item> occasions = <Item>[];
  // List<Item> seasons = <Item>[];
  // List<Item> patterns = <Item>[];

  void init(BuildContext context) async {
    toggleBlocking(block: true, notify: true);

    try {
      // Use Future.wait to run all API calls in parallel
      final results = await Future.wait([
        _categoriesEndpoint.categories(),
        _closetEndpoint.listWardrobes(),
        // _attributesEndpoint.occasions(),
        // _attributesEndpoint.seasons(),
        // _attributesEndpoint.patterns(),
      ]);

      categories = results[0].manyData(Item.fromJson) ?? [];
      closets = results[1].manyData(Closet.fromJson) ?? [];
      // occasions = results[1].manyData(Item.fromJson) ?? [];
      // seasons = results[2].manyData(Item.fromJson) ?? [];
      // patterns = results[3].manyData(Item.fromJson) ?? [];
    } on DioException catch (e) {
      if (context.mounted && e is ErrorResponse) {
        DialogService.of(
          context,
        ).showError(e.handleErrorResponse() ?? e.message.toString());
      }
    } finally {
      items.add(AddItem());
      toggleBlocking(block: false, notify: true);
    }
  }

  void addDuplicate() {
    if (items.length == 10) return;
    items.add(AddItem());
    notifyListeners();
  }

  void updateItem(AddItem item, int index, String value) {
    item.name = value;
    items[index] = item;
    notifyListeners();
  }

  void updateCategory(Item? value) {
    category = value;
    notifyListeners();
  }

  void updateOccasion(AddItem item, int index, Item? value) {
    item.occasion = value;
    items[index] = item;
    notifyListeners();
  }

  void updateSeason(AddItem item, int index, Item? value) {
    item.season = value;
    items[index] = item;
    notifyListeners();
  }

  void updatePattern(AddItem item, int index, Item? value) {
    item.pattern = value;
    items[index] = item;
    notifyListeners();
  }

  final formKey = GlobalKey<FormState>();

  String? imageFilePath;

  TextEditingController textEditingController = TextEditingController();

  // You can replace your old `image` function with this one.
  void showImagePickerOptions(
    BuildContext context,
    AddItem item,
    int index,
  ) async {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (builder) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Wrap(
              children: <Widget>[
                // Gallery Option
                ListTile(
                  leading: const Icon(Icons.photo_library),
                  title: const Text('Choose from Gallery'),
                  onTap: () {
                    _pickImage(ImageSource.gallery, item);
                    Navigator.of(context).pop(); // Close the bottom sheet
                  },
                ), // Camera Option
                ListTile(
                  leading: const Icon(Icons.camera_alt),
                  title: const Text('Take a Photo'),
                  onTap: () {
                    _pickImage(ImageSource.camera, item);
                    Navigator.of(context).pop(); // Close the bottom sheet
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Helper function to handle the actual image picking
  Future<void> _pickImage(ImageSource source, AddItem item) async {
    final pickedFile = await ImagePicker().pickImage(
      source: source,
      imageQuality: 80, // Optional: You can set image quality
    );

    if (pickedFile != null) {
      imageFilePath = pickedFile.path;
    }

    notifyListeners();
  }

  /// Validates all items in the list.
  /// Returns an error message string if validation fails, otherwise returns null.
  String? validateItems() {
    // Optional: Check if the list is empty first.
    if (items.isEmpty) {
      return "Please add at least one clothing item.";
    }

    // Loop through each item to check its properties.
    for (int i = 0; i < items.length; i++) {
      final item = items[i];
      final itemNumber = i + 1; // For user-friendly messages like "item #1"

      // Check 1: Validate the name.
      // It fails if the name is null or is just empty spaces.
      if (item.name == null || item.name!.trim().isEmpty) {
        return "Please enter a name for item #$itemNumber.";
      }

      // Check 2: Validate the category.
      // It fails if the category is null.
      if (item.category == null) {
        return "Please select a category for item #$itemNumber.";
      }
    }

    // If the loop completes without returning, all items are valid.
    return null;
  }

  /// Processes a single item: adds it to the DB and then uploads its image.
  /// Throws an error if any step fails.
  Future<void> processSingleItem(AddItem item) async {
    try {
      // STEP 1: Add the item's details (name, category, etc.)
      DataResponse response = await _addItemEndpoint.item(
        AddItemDTO(
          name: item.name ?? '',
          category: item.category!.id!,
          pattern: item.pattern?.id,
          season: item.season?.id,
          occasion: item.occasion?.id,
        ),
      );

      // Extract the new item's ID from the response
      final int? itemId = response.data(Wardrobe.fromJson)?.id;

      // STEP 2: Upload the image for that new item ID
      // Only attempt to upload if there is a file path
      if (itemId != null && item.file != null && item.file!.isNotEmpty) {
        await _addItemEndpoint.image(itemId, File(item.file!));
      }
    } catch (e) {
      // If anything fails for this item, print a message and rethrow the error.
      // Future.wait will catch this and stop the entire process.
      print("Failed to process item '${item.name}': $e");
      rethrow;
    }
  }

  /// Validates and submits all items and their images concurrently.
  Future<void> submitAllItems(BuildContext context) async {
    // Optional: Add your validation logic first
    final errorMessage = validateItems();
    if (errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMessage),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    toggleBlocking(block: true, notify: true);
    try {
      EasyLoading.show(status: 'Adding items into Wardrobe!!');

      // 1. Create a list of futures by calling the helper for each item
      final List<Future<void>> uploadFutures = items
          .map((item) => processSingleItem(item))
          .toList();

      // 2. Execute all of them in parallel and wait for them to complete
      await Future.wait(uploadFutures);

      items = []; // remove all
      items.add(AddItem()); // add one item

      // If we reach here, everything was successful!

      EasyLoading.showSuccess('All items uploaded successfully!');
      if (context.mounted) {
        AutoRouter.of(context).maybePop(true);
      }
    } on DioException catch (e) {
      // This will catch the FIRST error that occurs in any of the parallel tasks
      if (context.mounted && e is ErrorResponse) {
        DialogService.of(
          context,
        ).showError(e.handleErrorResponse() ?? e.toString());
      }
    } finally {
      EasyLoading.dismiss();
      toggleBlocking(block: false, notify: true);
    }
  }

  void removeItem(int index) {
    items.removeAt(index);
    notifyListeners();
  }

  void add(Closet closet) {
    selectedClosets.add(closet);
    notifyListeners();
  }

  void remove(Closet closet) {
    selectedClosets.remove(closet);
    notifyListeners();
  }
}
