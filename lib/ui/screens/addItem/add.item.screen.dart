import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';
import 'package:wardrobe_flutter/core/data/models/item.dart';
import 'package:wardrobe_flutter/core/data/models/wardrobe.item.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/add.item.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/circle.image.picker.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/custom.text.field.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/dot.background.painter.dart';

@RoutePage()
class AddWardrobeItemScreen extends StatelessWidget {
  const AddWardrobeItemScreen({super.key, this.wardrobe});

  final Wardrobe? wardrobe;

  @override
  Widget build(BuildContext context) {
    return AddItemViewModel.buildWithProvider(
      builder: (_, _) {
        return _AddItem();
      },
      wardrobe: wardrobe,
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
        title: Text(
          model.wardrobe != null ? "Edit Item" : "Add Item",
          style: TextStyle(
            fontFamily: "PlaywriteUSTrad",
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.black87,
          ),
        ),
      ),
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,

          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/images/bg_white.png',
                fit: BoxFit.cover,
                opacity: AlwaysStoppedAnimation(0.4),
              ),
            ),

            SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  DashedCircleImagePicker(
                    onTap: () => model.showImagePickerOptions(context),
                    image: model.imageFilePath,
                    url: model.wardrobe?.images?.original,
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
                          CustomTextField(
                            label: "Item Name",
                            hint: "e.a. Blue Denim Jacket",
                            controller: model.textEditingController,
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
                            borderRadius: BorderRadius.all(
                              Radius.circular(0),
                            ),
                            placeholder: "Choose category *",
                            items: model.categories,
                            value: model.category,
                            onChanged: (value) {
                              model.updateCategory(value);
                            },
                          ),

                          const SizedBox(height: 16),

                          _buildSelectChipMultiple(
                            'Wardrobes',
                            'Choose wardrobes',
                            context,
                            borderRadius: BorderRadius.all(
                              Radius.circular(0),
                            ),
                            items: model.closets,
                            values: model.selectedClosets,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  /// Buttons
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFFDBA74),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 14,
                          ),
                        ),
                        onPressed: () {
                          if (model.wardrobe == null) {
                            model.submitAllItems(context);
                          } else {
                            model.updateAllItems(context);
                          }
                        },
                        child: Text(
                          model.wardrobe != null
                              ? "Update"
                              : "Save to Wardrobe",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            fontFamily: "PlaywriteUSModern",
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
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
        const SizedBox(height: 8),
        DropdownButtonFormField(
          hint: Text(
            hint,
            style: const TextStyle(
              fontSize: 16,
              fontFamily: "PlaywriteUSModern",
              color: Colors.black54,
            ),
          ),
          initialValue: value,
          items: items
              .map(
                (e) => DropdownMenuItem(
                  value: e,
                  child: Text(
                    e.name ?? '',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      fontFamily: "PlaywriteUSModern",
                    ),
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
          validator: (value) {
            if (value == null) return 'Category should not be blank';
            return null;
          },
        ),
      ],
    );
  }

  /// Custom styled dropdown (flat, with icon + beige background)
  Widget _buildSelectChipMultiple(
    String label,
    String hint,
    BuildContext context, {
    required BorderRadius borderRadius,
    required List<Closet> items,
    required Set<int> values,
  }) {
    AddItemViewModel model = AddItemViewModel.provide(context);

    return SizedBox(
      width: double.infinity,
      child: Column(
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

          const SizedBox(height: 8),

          Wrap(
            spacing: 8,
            children: model.closets.map((wardrobe) {
              final isSelected = model.selectedClosets.contains(wardrobe.id!);

              return FilterChip(
                label: Text(
                  wardrobe.name ?? '',
                  style: const TextStyle(
                    fontFamily: "PlaywriteUSModern",
                    fontSize: 13,
                  ),
                ),
                selected: isSelected,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                selectedColor: Color(0xFFFDBA74),
                onSelected: (bool value) {
                  if (value == true) {
                    model.add(wardrobe);
                  } else {
                    model.remove(wardrobe);
                  }
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
