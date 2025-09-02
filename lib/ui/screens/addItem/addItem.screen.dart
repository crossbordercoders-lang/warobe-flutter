import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/models/item.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/item/add.item.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/add.item.viewmodel.dart';

@RoutePage()
class AddItemScreen extends StatelessWidget {
  const AddItemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AddItemViewModel.buildWithProvider(
      builder: (_, _) {
        return _AddItem();
      },
    );
  }
}

class _AddItem extends StatelessWidget {
  // final _formKey = GlobalKey<FormState>();
  //
  // /// Multiple sections (each with image + style + occasion + season)
  // List<Map<String, dynamic>> sections = [
  //   {"image": null, "style": null, "occasion": null, "season": null},
  // ];
  //
  // final picker = ImagePicker();
  //
  // final List<String> styles = ["Casual", "Party", "Formal", "Sporty"];
  // final List<String> occasions = ["Work", "Travel", "Event", "Daily"];
  // final List<String> seasons = ["Summer", "Winter", "Spring", "Autumn"];
  //
  // Future<void> _pickImage(int index) async {
  //   final pickedFile = await picker.pickImage(
  //     source: ImageSource.gallery,
  //   ); // gallery for now
  //   if (pickedFile != null) {
  //     setState(() {
  //       sections[index]["image"] = File(pickedFile.path);
  //     });
  //   }
  // }
  //
  // void _duplicateSection(int index) {
  //   setState(() {
  //     sections.add({
  //       "image": null,
  //       "style": null,
  //       "occasion": null,
  //       "season": null,
  //     });
  //   });
  // }
  //
  // void _saveItems() {
  //   if (_formKey.currentState!.validate()) {
  //     // Business logic to save wardrobe items
  //     ScaffoldMessenger.of(
  //       context,
  //     ).showSnackBar(const SnackBar(content: Text("Items saved to wardrobe!")));
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    AddItemViewModel model = AddItemViewModel.provide(context);

    return Scaffold(
      backgroundColor: const Color(0xFFFDF9F7),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => AutoRouter.of(context).maybePop(),
        ),
        title: const Text(
          "Add Item",
          style: TextStyle(
            fontFamily: "PlaywriteUSTrad",
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.black87,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.separated(
                shrinkWrap: true,
                padding: EdgeInsets.all(16),
                physics: BouncingScrollPhysics(),
                primary: true,
                itemCount: model.items.length,
                itemBuilder: (context, index) {
                  AddItem item = model.items[index];

                  return Stack(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          GestureDetector(
                            onTap: () {
                              model.showImagePickerOptions(
                                context,
                                item,
                                index,
                              );
                            },
                            child: Container(
                              height: 140,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF7C27D),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Center(
                                child: item.file == null
                                    ? Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: const [
                                          Icon(
                                            Icons.camera_alt,
                                            size: 40,
                                            color: Colors.white,
                                          ),
                                          SizedBox(height: 8),
                                          Text(
                                            "Take a Photo",
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: "PlaywriteUSModern",
                                              color: Colors.white,
                                            ),
                                          ),
                                        ],
                                      )
                                    : ClipRRect(
                                        borderRadius: BorderRadius.circular(16),
                                        child: Image.file(
                                          File(item.file.toString()),
                                          height: 140,
                                          width: double.infinity,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),

                          Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 4,
                            child: Column(
                              children: [
                                // NEW: Name Text Field
                                TextFormField(
                                  onChanged: (value) {
                                    model.updateItem(item, index, value);
                                  },
                                  onFieldSubmitted: (value) {
                                    model.updateItem(item, index, value);
                                  },
                                  decoration: InputDecoration(
                                    hintText:
                                        "Enter item name (e.g., Blue Denim Jacket)",
                                    filled: true,
                                    fillColor: Colors.white,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(16),
                                        topRight: Radius.circular(16),
                                      ),
                                      borderSide: BorderSide.none,
                                    ),
                                    hintStyle: const TextStyle(
                                      color: Colors.grey,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: "PlaywriteUSModern",
                                    ),
                                    labelStyle: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: "PlaywriteUSModern",
                                    ),
                                  ),
                                ),
                                Divider(color: Colors.grey, height: 1),
                                _buildStyledDropdown(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(0),
                                  ),
                                  placeholder: "Choose category *",
                                  items: model.categories,
                                  value: item.category,
                                  onChanged: (value) =>
                                      model.updateCategory(item, index, value),
                                ),
                                Divider(color: Colors.grey, height: 1),
                                _buildStyledDropdown(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(0),
                                  ),
                                  placeholder: "Choose occasion",
                                  items: model.occasions,
                                  value: item.occasion,
                                  onChanged: (value) =>
                                      model.updateOccasion(item, index, value),
                                ),
                                Divider(color: Colors.grey, height: 1),
                                _buildStyledDropdown(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(0),
                                  ),
                                  placeholder: "Choose season",
                                  items: model.seasons,
                                  value: item.season,
                                  onChanged: (value) =>
                                      model.updateSeason(item, index, value),
                                ),
                                Divider(color: Colors.grey, height: 1),
                                _buildStyledDropdown(
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(16),
                                    bottomRight: Radius.circular(16),
                                  ),
                                  placeholder: "Choose pattern",
                                  items: model.patterns,
                                  value: item.pattern,
                                  onChanged: (value) =>
                                      model.updatePattern(item, index, value),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      if (index != 0)
                        Positioned(
                          top: 8, // Adjusted for new button style
                          right: 8, // Adjusted for new button style
                          child: OutlinedButton.icon(
                            onPressed: () {
                              model.removeItem(index);
                            },
                            label: const Text("Delete Item"), // Text
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.redAccent,
                              // Color for icon and text
                              side: const BorderSide(color: Colors.redAccent),
                              // Border color
                              backgroundColor: Colors.white,
                              // A solid background
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  20,
                                ), // Rounded corners
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                },
                separatorBuilder: (BuildContext context, int index) {
                  return SizedBox(height: 16);
                },
              ),
            ),

            const SizedBox(height: 16),

            /// Buttons
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          side: const BorderSide(color: Color(0xFFF7C27D)),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 14,
                          ),
                        ),
                        onPressed: () {
                          model.addDuplicate();
                        },
                        child: const Text(
                          "Duplicate",
                          style: TextStyle(
                            color: Color(0xFFF7C27D),
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            fontFamily: "PlaywriteUSModern",
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFF7C27D),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 14,
                          ),
                        ),
                        onPressed: () {
                          model.submitAllItems(context);
                        },
                        child: const Text(
                          "Save to Wardrobe",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            fontFamily: "PlaywriteUSModern",
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Custom styled dropdown (flat, with icon + beige background)
  Widget _buildStyledDropdown({
    required BorderRadius borderRadius,
    required String placeholder,
    required List<Item> items,
    required Item? value,
    required ValueChanged<Item?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: borderRadius,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<Item>(
          value: value,
          isExpanded: true,
          hint: Row(
            children: [
              // Icon(icon, color: Colors.black54),
              // const SizedBox(width: 12),
              Text(
                placeholder,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  fontFamily: "PlaywriteUSModern",
                ),
              ),
            ],
          ),
          items: items
              .map(
                (e) => DropdownMenuItem(
                  value: e,
                  child: Row(
                    children: [
                      // Icon(icon, color: Colors.black54, size: 20),
                      // const SizedBox(width: 12),
                      Text(
                        e.name ?? '',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          fontFamily: "PlaywriteUSModern",
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
