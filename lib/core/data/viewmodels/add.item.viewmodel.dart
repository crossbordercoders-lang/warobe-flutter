import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';
import 'package:wardrobe_flutter/core/data/models/item.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/models/wardrobe.item.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/item/add.item.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/add.item.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/attributes.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/categories.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/closet.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/data.response.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/error.response.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/events/item.delete.event.dart';
import 'package:wardrobe_flutter/core/events/item.update.event.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';
import 'package:wardrobe_flutter/core/services/ui/dialog.service.dart';
import 'package:wardrobe_flutter/main.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/loader.dart';

///
/// [AddItemViewModel]
///
class AddItemViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  AddItemViewModel({this.wardrobe}) {
    user = authenticationService.user;
  }

  final AddItemEndpoint _addItemEndpoint = AddItemEndpoint();
  final CategoriesEndpoint _categoriesEndpoint = CategoriesEndpoint();
  final AttributesEndpoint _attributesEndpoint = AttributesEndpoint();
  final ClosetEndpoint _closetEndpoint = ClosetEndpoint();

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  ///
  User? user;

  Wardrobe? wardrobe;

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<AuthState, AddItemViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
    Wardrobe? wardrobe,
  }) {
    return ChangeNotifierProxyProvider<AuthState, AddItemViewModel>(
      create: (BuildContext context) =>
          AddItemViewModel(wardrobe: wardrobe)..init(context),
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

  List<Item> categories = <Item>[];
  List<Item> occasions = <Item>[];
  List<Closet> closets = <Closet>[];

  Item? category;
  Item? subCategory;
  Item? selectedOccasion;

  Set<int> selectedClosets = {};

  void init(BuildContext context) async {
    toggleBlocking(block: true, notify: true);
    try {
      // Use Future.wait to run all API calls in parallel
      final results = await Future.wait([
        _categoriesEndpoint.categories(),
        _closetEndpoint.listWardrobes(),
        _attributesEndpoint.occasions(),
      ]);

      categories = results[0].manyData(Item.fromJson) ?? [];
      closets = results[1].manyData(Closet.fromJson) ?? [];
      occasions = results[2].manyData(Item.fromJson) ?? [];

      textEditingController.text = wardrobe?.name ?? '';
      category = wardrobe?.category;
      subCategory = wardrobe?.subcategory;
      selectedOccasion = wardrobe?.occasion;
      selectedClosets = wardrobe?.wardrobes?.map((e) => e.id!).toSet() ?? {};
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

  void updateCategory(Item? value) {
    if (value?.subCategories?.isEmpty == true) {
      subCategory = null;
    }
    category = value;
    notifyListeners();
  }

  void updateOccasion(Item? value) {
    selectedOccasion = value;
    notifyListeners();
  }

  void updateSubCategory(Item? value) {
    subCategory = value;
    notifyListeners();
  }

  final formKey = GlobalKey<FormState>();

  String? imageFilePath;

  TextEditingController textEditingController = TextEditingController();

  // You can replace your old `image` function with this one.
  void showImagePickerOptions(BuildContext context) async {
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
                    _pickImage(ImageSource.gallery);
                    Navigator.of(context).pop(); // Close the bottom sheet
                  },
                ), // Camera Option
                ListTile(
                  leading: const Icon(Icons.camera_alt),
                  title: const Text('Take a Photo'),
                  onTap: () {
                    _pickImage(ImageSource.camera);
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
  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await ImagePicker().pickImage(
      source: source,
      imageQuality: null, // Optional: You can set image quality
    );

    if (pickedFile != null) {
      final file = File(pickedFile.path);

      // Compress to about 70% quality
      final compressed = await FlutterImageCompress.compressAndGetFile(
        file.absolute.path,
        "${file.path}_compressed.jpg",
        quality: 70, // Quality percentage (not exact size but close)
      );

      debugPrint("Original: ${file.lengthSync()} bytes");
      debugPrint("Compressed: ${File(compressed!.path).lengthSync()} bytes");

      imageFilePath = compressed.path;
    }

    notifyListeners();
  }

  Future<void> processSingleItem() async {
    try {
      // STEP 1: Add the item's details (name, category, etc.)
      DataResponse response = await _addItemEndpoint.item(
        AddItemDTO(
          name: textEditingController.text,
          category: category!.id!,
          subcategoryId: subCategory?.id,
          wardrobes: selectedClosets.toList(),
          occasion: selectedOccasion!.id,
        ),
      );

      // Extract the new item's ID from the response
      final int? itemId = response.data(Wardrobe.fromJson)?.id;

      // STEP 2: Upload the image for that new item ID
      // Only attempt to upload if there is a file path
      if (itemId != null &&
          imageFilePath != null &&
          imageFilePath!.isNotEmpty) {
        DataResponse image = await _addItemEndpoint.image(
          itemId,
          File(imageFilePath.toString()),
        );
        wardrobe = image.data(Wardrobe.fromJson);
      }
    } catch (e) {
      // If anything fails for this item, print a message and rethrow the error.
      // Future.wait will catch this and stop the entire process.
      debugPrint("Failed to process item : $e");
      rethrow;
    }
  }

  Future<void> processUpdateItem() async {
    try {
      // STEP 1: Add the item's details (name, category, etc.)
      DataResponse response = await _addItemEndpoint.update(
        wardrobe!.id!,
        AddItemDTO(
          name: textEditingController.text,
          category: category!.id!,
          subcategoryId: subCategory?.id,
          wardrobes: selectedClosets.toList(),
          occasion: selectedOccasion!.id,
        ),
      );

      // Extract the new item's ID from the response
      wardrobe = response.data(Wardrobe.fromJson);
      final int? itemId = wardrobe?.id;

      // STEP 2: Upload the image for that new item ID
      // Only attempt to upload if there is a file path
      if (itemId != null &&
          imageFilePath != null &&
          imageFilePath!.isNotEmpty) {
        DataResponse image = await _addItemEndpoint.image(
          itemId,
          File(imageFilePath.toString()),
        );
        wardrobe = image.data(Wardrobe.fromJson);
      }
    } catch (e) {
      // If anything fails for this item, print a message and rethrow the error.
      // Future.wait will catch this and stop the entire process.
      debugPrint("Failed to process item : $e");
      rethrow;
    }
  }

  /// Validates and submits all items and their images concurrently.
  Future<void> submitAllItems(BuildContext context) async {
    if (formKey.currentState?.validate() == false) {
      return;
    } else if (imageFilePath == null || imageFilePath?.isEmpty == true) {
      DialogService.of(context).showError('Item image is required');
    } else {
      toggleBlocking(block: true, notify: true);
      try {
        EasyLoading.show(status: 'Adding item...', indicator: Loader());

        // 1. Create a list of futures by calling the helper for each item
        await processSingleItem();

        EasyLoading.showSuccess('Item added successfully!');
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
  }

  /// Validates and submits all items and their images concurrently.
  Future<void> updateAllItems(BuildContext context) async {
    if (formKey.currentState?.validate() == false) {
      return;
    } else if (wardrobe?.images == null &&
        (imageFilePath == null || imageFilePath?.isEmpty == true)) {
      DialogService.of(context).showError('Item image is required');
    } else {
      toggleBlocking(block: true, notify: true);
      try {
        EasyLoading.show(status: 'Updating item...', indicator: Loader());

        // 1. Create a list of futures by calling the helper for each item
        await processUpdateItem();

        wardrobeEventBus.fire(
          ItemUpdateEvent(refresh: true, wardrobe: wardrobe),
        );

        EasyLoading.showSuccess('Item updated successfully!');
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
  }

  void toggleItem(int id) {
    if (selectedClosets.contains(id)) {
      selectedClosets.remove(id);
    } else {
      selectedClosets.add(id);
    }
    notifyListeners();
  }

  void confirmDeleteItem(BuildContext context) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text("Delete Item"),
          content: const Text("Are you sure you want to delete this item?"),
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
      await deleteItem(context);
    }
  }

  Future<void> deleteItem(BuildContext context) async {
    try {
      EasyLoading.show(status: 'Deleting item...', indicator: const Loader());
      await _addItemEndpoint.deleteItem(wardrobe!.id!);

      wardrobeEventBus.fire(ItemDeleteEvent(refresh: true, wardrobe: wardrobe));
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
}
