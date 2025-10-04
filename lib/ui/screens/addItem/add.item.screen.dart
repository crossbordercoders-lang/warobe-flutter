import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/models/wardrobe.item.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/add.item.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/circle.image.picker.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/custom.drop.down.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/custom.text.field.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/select.chip.multiple.closet.dart';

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
        iconTheme: IconThemeData(color: Colors.black87),
        title: Text(
          model.wardrobe != null ? "Edit Item" : "Add Item",
          style: TextStyle(
            fontFamily: "PlaywriteUSTrad",
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.black87,
          ),
        ),
        actions: [
          if (model.wardrobe != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: () => model.confirmDeleteItem(context),
              ),
            ),
        ],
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
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Hero(
                    tag: 'item-picture-${model.wardrobe?.id}',
                    child: DashedCircleImagePicker(
                      onTap: () => model.showImagePickerOptions(context),
                      image: model.imageFilePath,
                      url: model.wardrobe?.images?.original,
                    ),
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

                          CustomDropdown(
                            label: 'Category',
                            hint: "Select a category",
                            borderRadius: BorderRadius.all(Radius.circular(0)),
                            placeholder: "Choose one",
                            items: model.categories,
                            value: model.category,
                            onChanged: (value) {
                              model.updateCategory(value);
                            },
                            validator: (value) {
                              if (value == null) return 'Choose one category';
                              return null;
                            },
                          ),

                          if (model.category?.subCategories?.isNotEmpty == true)
                            const SizedBox(height: 16),

                          if (model.category?.subCategories?.isNotEmpty == true)
                            CustomDropdown(
                              label: 'Sub Category',
                              hint: "Select a sub category",
                              borderRadius: BorderRadius.all(
                                Radius.circular(0),
                              ),
                              placeholder: "Choose one",
                              items: model.category?.subCategories ?? [],
                              value: model.subCategory,
                              onChanged: (value) {
                                model.updateSubCategory(value);
                              },
                            ),

                          const SizedBox(height: 16),

                          CustomDropdown(
                            label: 'Occasions',
                            hint: "Select a occasions",
                            borderRadius: BorderRadius.all(Radius.circular(0)),
                            placeholder: "Choose one",
                            items: model.occasions,
                            value: model.selectedOccasion,
                            onChanged: (value) {
                              model.updateOccasion(value);
                            },
                            validator: model.occasions.isEmpty
                                ? null
                                : (value) {
                                    if (value == null) {
                                      return 'Choose one occasion';
                                    }
                                    return null;
                                  },
                          ),

                          const SizedBox(height: 16),

                          SelectChipMultiple(
                            label: 'Wardrobes',
                            items: model.closets
                                .map((e) => ChipItem(e.id!, e.name ?? ''))
                                .toList(),
                            selectedValues: model.selectedClosets,
                            addChipItem: (value) => model.toggleItem(value),
                            removeChipItem: (value) => model.toggleItem(value),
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
                            borderRadius: BorderRadius.circular(24),
                          ),
                          minimumSize: Size.fromRadius(24),
                          elevation: 3,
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
                            fontSize: 16,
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
}
