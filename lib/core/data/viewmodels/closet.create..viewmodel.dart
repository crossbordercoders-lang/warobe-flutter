import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/closet.color.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/edit_wardrobe.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/closet.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/data.response.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/error.response.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/events/closet.list.event.dart';
import 'package:wardrobe_flutter/core/events/closet.update.event.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';
import 'package:wardrobe_flutter/core/services/ui/dialog.service.dart';
import 'package:wardrobe_flutter/main.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/loader.dart';

///
/// [ClosetCreateViewModel]
///
class ClosetCreateViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  ClosetCreateViewModel({this.closet}) {
    user = authenticationService.user;
  }

  final ClosetEndpoint _closetEndpoint = ClosetEndpoint();

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  Closet? closet;

  ///
  User? user;

  ScrollController scrollController = ScrollController();

  final formKey = GlobalKey<FormState>();

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<AuthState, ClosetCreateViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
    Closet? closet,
  }) {
    return ChangeNotifierProxyProvider<AuthState, ClosetCreateViewModel>(
      create: (BuildContext context) =>
          ClosetCreateViewModel(closet: closet)..getColors(context),
      update: (_, AuthState state, ClosetCreateViewModel? previous) =>
          previous!..update(state),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  ///
  /// Provide a built ViewModel
  ///
  static ClosetCreateViewModel provide(
    BuildContext context, {
    bool listen = true,
  }) {
    return Provider.of<ClosetCreateViewModel>(context, listen: listen);
  }

  ///
  void update(AuthState state) {
    user = state.user;
    textEditingController.text = closet?.name ?? '';
    notifyListeners();
  }

  var loading = false;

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

  void createCloset(BuildContext context) async {
    if (formKey.currentState?.validate() == false) {
      return;
    }

    try {
      EasyLoading.show(status: 'Creating your closet!', indicator: Loader());

      // 1. Create a list of futures by calling the helper for each item
      await processCloset();

      // If we reach here, everything was successful!
      EasyLoading.showSuccess('Closet created successfully!');
      if (context.mounted && closet != null) {
        wardrobeEventBus.fire(
          ClosetListEvent(refresh: true, isNew: true, closet: closet),
        );
        NavigationHelper.navigateToClosetDetailPopAndPush(context, closet!);
      }
    } on DioException catch (e) {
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

  void updateCloset(BuildContext context) async {
    if (formKey.currentState?.validate() == false) {
      return;
    }

    try {
      EasyLoading.show(status: 'Updating your closet!', indicator: Loader());

      // 1. Create a list of futures by calling the helper for each item
      await processUpdateCloset();

      // If we reach here, everything was successful!
      EasyLoading.showSuccess('Closet updated successfully!');
      if (context.mounted && closet != null) {
        wardrobeEventBus.fire(
          ClosetListEvent(refresh: true, isNew: true, closet: closet),
        );
        wardrobeEventBus.fire(ClosetUpdateEvent(refresh: true, closet: closet));
        AutoRouter.of(context).pop();
      }
    } on DioException catch (e) {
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

  /// Processes a single item: adds it to the DB and then uploads its image.
  /// Throws an error if any step fails.
  Future<void> processCloset() async {
    try {
      // STEP 1: Add the item's details (name, category, etc.)
      DataResponse response = await _closetEndpoint.createCloset(
        EditWardrobeDTO(
          name: textEditingController.text,
          colorId: selectedColor?.id,
        ),
      );

      // Extract the new item's ID from the response
      closet = response.data(Closet.fromJson);
      final int? itemId = closet?.id;

      // STEP 2: Upload the image for that new item ID
      // Only attempt to upload if there is a file path
      if (itemId != null &&
          imageFilePath != null &&
          imageFilePath!.isNotEmpty) {
        final imageResponse = await _closetEndpoint.closetImage(
          itemId,
          File(imageFilePath!),
        );
        closet = imageResponse.data(Closet.fromJson);
      }
    } catch (e) {
      // If anything fails for this item, print a message and rethrow the error.
      // Future.wait will catch this and stop the entire process.
      debugPrint("Failed to process create closet $e");
      rethrow;
    }
  }

  Future<void> processUpdateCloset() async {
    try {
      // STEP 1: Add the item's details (name, category, etc.)
      DataResponse response = await _closetEndpoint.editCloset(
        closet!.id!,
        EditWardrobeDTO(
          name: textEditingController.text,
          colorId: selectedColor?.id,
        ),
      );

      // Extract the new item's ID from the response
      closet = response.data(Closet.fromJson);
      final int? itemId = closet?.id;

      // STEP 2: Upload the image for that new item ID
      // Only attempt to upload if there is a file path
      if (itemId != null &&
          imageFilePath != null &&
          imageFilePath!.isNotEmpty) {
        final imageResponse = await _closetEndpoint.closetImage(
          itemId,
          File(imageFilePath!),
        );
        closet = imageResponse.data(Closet.fromJson);
      }
    } catch (e) {
      // If anything fails for this item, print a message and rethrow the error.
      // Future.wait will catch this and stop the entire process.
      debugPrint("Failed to process update closet $e");
      rethrow;
    }
  }

  List<ClosetColor> closetColors = [];

  ClosetColor? selectedColor;

  void getColors(BuildContext context) async {
    try {
      toggleBlocking(block: true, notify: true);
      DataResponse response = await _closetEndpoint.getColors();
      closetColors = response.manyData(ClosetColor.fromJson) ?? [];
    } on DioException catch (e) {
      if (context.mounted && e is ErrorResponse) {
        DialogService.of(
          context,
        ).showError(e.handleErrorResponse() ?? e.toString());
      }
    } finally {
      selectedColor = closetColors
          .where((element) => element.code == closet?.colorCode)
          .cast<ClosetColor?>()
          .firstOrNull;
      toggleBlocking(block: false, notify: true);
    }
  }

  Color fromHex(String hexCode) {
    return Color(int.parse(hexCode.substring(1, 7), radix: 16) + 0xFF000000);
  }

  void updateColor(ClosetColor color) {
    selectedColor = color;
    notifyListeners();
  }
}
