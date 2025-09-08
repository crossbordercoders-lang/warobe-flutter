import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';
import 'package:wardrobe_flutter/core/data/models/item.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/add.item.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/circle.image.picker.dart';

@RoutePage()
class AddWardrobeItemScreen extends StatelessWidget {
  const AddWardrobeItemScreen({super.key});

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
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// Image placeholder
              DashedCircleImagePicker(
                onTap:
                    () {}, // onTap: () => model.showImagePickerOptions(context),
                image: model.imageFilePath,
              ),

              const SizedBox(height: 24),

              /// Form
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 20,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Form(
                  key: model.formKey,
                  child: Column(
                    children: [
                      _buildTextField(
                        "Item Name",
                        "e.a. Blue Denim Jacket",
                        model.textEditingController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Item name should not be blank';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 16),

                      _buildDropdown(
                        'Category',
                        'Choose category',
                        borderRadius: BorderRadius.all(Radius.circular(0)),
                        placeholder: "Choose category *",
                        items: model.categories,
                        value: model.category,
                        onChanged: (value) {
                          model.updateCategory(value);
                        },
                      ),

                      const SizedBox(height: 16),

                      _buildDropdownMultiple(
                        'Wardrobes',
                        'Choose wardrobes',
                        context,
                        borderRadius: BorderRadius.all(Radius.circular(0)),
                        items: model.closets,
                        values: model.selectedClosets,
                      ),
                    ],
                  ),
                ),
              ),

              // Expanded(
              //   child: ListView.separated(
              //     shrinkWrap: true,
              //     padding: EdgeInsets.all(16),
              //     physics: BouncingScrollPhysics(),
              //     primary: true,
              //     itemCount: model.items.length,
              //     itemBuilder: (context, index) {
              //       AddItem item = model.items[index];
              //
              //       return Stack(
              //         children: [
              //           Column(
              //             crossAxisAlignment: CrossAxisAlignment.stretch,
              //             children: [
              //               GestureDetector(
              //                 onTap: () {
              //                   model.showImagePickerOptions(
              //                     context,
              //                     item,
              //                     index,
              //                   );
              //                 },
              //                 child: Container(
              //                   height: 140,
              //                   decoration: BoxDecoration(
              //                     color: const Color(0xFFF7C27D),
              //                     borderRadius: BorderRadius.circular(16),
              //                   ),
              //                   child: Center(
              //                     child: item.file == null
              //                         ? Column(
              //                             mainAxisAlignment:
              //                                 MainAxisAlignment.center,
              //                             children: const [
              //                               Icon(
              //                                 Icons.camera_alt,
              //                                 size: 40,
              //                                 color: Colors.white,
              //                               ),
              //                               SizedBox(height: 8),
              //                               Text(
              //                                 "Take a Photo",
              //                                 style: TextStyle(
              //                                   fontSize: 16,
              //                                   fontWeight: FontWeight.bold,
              //                                   fontFamily: "PlaywriteUSModern",
              //                                   color: Colors.white,
              //                                 ),
              //                               ),
              //                             ],
              //                           )
              //                         : ClipRRect(
              //                             borderRadius: BorderRadius.circular(
              //                               16,
              //                             ),
              //                             child: Image.file(
              //                               File(item.file.toString()),
              //                               height: 140,
              //                               width: double.infinity,
              //                               fit: BoxFit.cover,
              //                             ),
              //                           ),
              //                   ),
              //                 ),
              //               ),
              //
              //               const SizedBox(height: 16),
              //
              //               Card(
              //                 shape: RoundedRectangleBorder(
              //                   borderRadius: BorderRadius.circular(16),
              //                 ),
              //                 elevation: 4,
              //                 child: Column(
              //                   children: [
              //                     // NEW: Name Text Field
              //                     TextFormField(
              //                       onChanged: (value) {
              //                         model.updateItem(item, index, value);
              //                       },
              //                       onFieldSubmitted: (value) {
              //                         model.updateItem(item, index, value);
              //                       },
              //                       decoration: InputDecoration(
              //                         hintText:
              //                             "Enter item name (e.g., Blue Denim Jacket)",
              //                         filled: true,
              //                         fillColor: Colors.white,
              //                         border: OutlineInputBorder(
              //                           borderRadius: BorderRadius.only(
              //                             topLeft: Radius.circular(16),
              //                             topRight: Radius.circular(16),
              //                           ),
              //                           borderSide: BorderSide.none,
              //                         ),
              //                         hintStyle: const TextStyle(
              //                           color: Colors.grey,
              //                           fontSize: 14,
              //                           fontWeight: FontWeight.w500,
              //                           fontFamily: "PlaywriteUSModern",
              //                         ),
              //                         labelStyle: const TextStyle(
              //                           color: Colors.black,
              //                           fontSize: 14,
              //                           fontWeight: FontWeight.w500,
              //                           fontFamily: "PlaywriteUSModern",
              //                         ),
              //                       ),
              //                     ),
              //                     Divider(color: Colors.grey, height: 1),
              //                     _buildStyledDropdown(
              //                       borderRadius: BorderRadius.all(
              //                         Radius.circular(0),
              //                       ),
              //                       placeholder: "Choose category *",
              //                       items: model.categories,
              //                       value: item.category,
              //                       onChanged: (value) => model.updateCategory(
              //                         item,
              //                         index,
              //                         value,
              //                       ),
              //                     ),
              //                     Divider(color: Colors.grey, height: 1),
              //                     // _buildStyledDropdown(
              //                     //   borderRadius: BorderRadius.all(
              //                     //     Radius.circular(0),
              //                     //   ),
              //                     //   placeholder: "Choose occasion",
              //                     //   items: model.occasions,
              //                     //   value: item.occasion,
              //                     //   onChanged: (value) => model.updateOccasion(
              //                     //     item,
              //                     //     index,
              //                     //     value,
              //                     //   ),
              //                     // ),
              //                     Divider(color: Colors.grey, height: 1),
              //                     // _buildStyledDropdown(
              //                     //   borderRadius: BorderRadius.all(
              //                     //     Radius.circular(0),
              //                     //   ),
              //                     //   placeholder: "Choose season",
              //                     //   items: model.seasons,
              //                     //   value: item.season,
              //                     //   onChanged: (value) =>
              //                     //       model.updateSeason(item, index, value),
              //                     // ),
              //                     Divider(color: Colors.grey, height: 1),
              //                     // _buildStyledDropdown(
              //                     //   borderRadius: BorderRadius.only(
              //                     //     bottomLeft: Radius.circular(16),
              //                     //     bottomRight: Radius.circular(16),
              //                     //   ),
              //                     //   placeholder: "Choose pattern",
              //                     //   items: model.patterns,
              //                     //   value: item.pattern,
              //                     //   onChanged: (value) =>
              //                     //       model.updatePattern(item, index, value),
              //                     // ),
              //                   ],
              //                 ),
              //               ),
              //             ],
              //           ),
              //
              //           if (index != 0)
              //             Positioned(
              //               top: 8, // Adjusted for new button style
              //               right: 8, // Adjusted for new button style
              //               child: OutlinedButton.icon(
              //                 onPressed: () {
              //                   model.removeItem(index);
              //                 },
              //                 label: const Text("Delete Item"), // Text
              //                 style: OutlinedButton.styleFrom(
              //                   foregroundColor: Colors.redAccent,
              //                   // Color for icon and text
              //                   side: const BorderSide(color: Colors.redAccent),
              //                   // Border color
              //                   backgroundColor: Colors.white,
              //                   // A solid background
              //                   shape: RoundedRectangleBorder(
              //                     borderRadius: BorderRadius.circular(
              //                       20,
              //                     ), // Rounded corners
              //                   ),
              //                   padding: const EdgeInsets.symmetric(
              //                     horizontal: 12,
              //                     vertical: 8,
              //                   ),
              //                 ),
              //               ),
              //             ),
              //         ],
              //       );
              //     },
              //     separatorBuilder: (BuildContext context, int index) {
              //       return SizedBox(height: 16);
              //     },
              //   ),
              // ),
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
      ),
    );
  }

  Widget _buildTextField(
    String label,
    String hint,
    TextEditingController controller, {
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontFamily: "PlaywriteUSModern",
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 4),
        TextFormField(
          controller: controller,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(
              fontSize: 16,
              fontFamily: "PlaywriteUSModern",
              color: Colors.black54,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade400),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.grey, width: 1.5),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
          ),
        ),
      ],
    );
  }

  /// Custom styled dropdown (flat, with icon + beige background)
  Widget _buildDropdown(
    String label,
    String hint, {
    required BorderRadius borderRadius,
    required String placeholder,
    required List<Item> items,
    required Item? value,
    required ValueChanged<Item?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontFamily: "PlaywriteUSModern",
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 4),
        DropdownButtonFormField(
          items: items
              .map(
                (e) => DropdownMenuItem(
                  value: e,
                  child: Row(
                    children: [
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
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(
              fontSize: 16,
              fontFamily: "PlaywriteUSModern",
              color: Colors.black54,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade400),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.grey, width: 1.5),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
          ),
        ),
      ],
    );
  }

  /// Custom styled dropdown (flat, with icon + beige background)
  Widget _buildDropdownMultiple(
    String label,
    String hint,
    BuildContext context, {
    required BorderRadius borderRadius,
    required List<Closet> items,
    required List<Closet> values,
  }) {
    AddItemViewModel model = AddItemViewModel.provide(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontFamily: "PlaywriteUSModern",
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 4),
        DropdownButtonFormField(
          isExpanded: true,
          items: items.map((e) {
            return DropdownMenuItem(
              value: e,
              child: Row(
                children: [
                  Checkbox(
                    value: model.selectedClosets.contains(e),
                    onChanged: (checked) {
                      // Need to notify Flutter UI
                      (context as Element).markNeedsBuild();

                      if (checked == true) {
                        model.add(e);
                      } else {
                        model.remove(e);
                      }
                    },
                  ),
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
            );
          }).toList(),
          onChanged: (value) {
            // we don’t use this for single selection,
            // multi-select handled in Checkbox above
          },
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(
              fontSize: 16,
              fontFamily: "PlaywriteUSModern",
              color: Colors.black54,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade400),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.grey, width: 1.5),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
          ),
        ),

        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: -8,
          children: model.selectedClosets.map((wardrobe) {
            return Chip(
              label: Text(
                wardrobe.name ?? '',
                style: const TextStyle(
                  fontFamily: "PlaywriteUSModern",
                  fontSize: 13,
                ),
              ),
              backgroundColor: Colors.brown.shade100,
              deleteIcon: const Icon(Icons.close, size: 18),
              onDeleted: () {
                model.remove(wardrobe);
              },
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
