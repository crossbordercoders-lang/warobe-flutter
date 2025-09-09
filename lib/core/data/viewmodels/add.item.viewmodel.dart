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
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/add_to_wardrobe.dto.dart';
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

  List<Item> categories = <Item>[];
  List<Closet> closets = <Closet>[];

  Item? category;
  List<Closet> selectedClosets = <Closet>[];

  void init(BuildContext context) async {
    toggleBlocking(block: true, notify: true);
    try {
      // Use Future.wait to run all API calls in parallel
      final results = await Future.wait([
        _categoriesEndpoint.categories(),
        _closetEndpoint.listWardrobes(),
      ]);

      categories = results[0].manyData(Item.fromJson) ?? [];
      closets = results[1].manyData(Closet.fromJson) ?? [];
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
    category = value;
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
      imageQuality: 80, // Optional: You can set image quality
    );

    if (pickedFile != null) {
      imageFilePath = pickedFile.path;
    }

    notifyListeners();
  }

  Future<void> processSingleItem() async {
    try {
      // STEP 1: Add the item's details (name, category, etc.)
      DataResponse response = await _addItemEndpoint.item(
        AddItemDTO(name: textEditingController.text, category: category!.id!),
      );

      // Extract the new item's ID from the response
      final int? itemId = response.data(Wardrobe.fromJson)?.id;

      // STEP 2: Upload the image for that new item ID
      // Only attempt to upload if there is a file path
      if (itemId != null &&
          imageFilePath != null &&
          imageFilePath!.isNotEmpty) {
        await _addItemEndpoint.image(itemId, File(imageFilePath.toString()));

        try {
          await _addItemEndpoint.itemToWardrobe(
            itemId,
            AddToWardrobeDTO(
              wardrobes: selectedClosets.map((e) => e.id!).toList(),
            ),
          );
        } catch (e) {
          debugPrint("Failed to add wardrobe : $e");
        }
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
    }

    toggleBlocking(block: true, notify: true);
    try {
      EasyLoading.show(status: 'Add item into Wardrobe!!');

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

  void add(Closet closet) {
    selectedClosets.add(closet);
    notifyListeners();
  }

  void remove(Closet closet) {
    selectedClosets.remove(closet);
    notifyListeners();
  }
}
