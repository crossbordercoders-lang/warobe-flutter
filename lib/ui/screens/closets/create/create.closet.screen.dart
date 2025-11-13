import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/closet.create..viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/circle.image.picker.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/custom.text.field.dart';

@RoutePage()
class CreateClosetScreen extends StatelessWidget {
  const CreateClosetScreen({super.key, this.closet});

  final Closet? closet;

  @override
  Widget build(BuildContext context) {
    return ClosetCreateViewModel.buildWithProvider(
      builder: (_, _) {
        return _CreateCloset();
      },
      closet: closet,
    );
  }
}

class _CreateCloset extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    ClosetCreateViewModel model = ClosetCreateViewModel.provide(context);

    return Scaffold(
      backgroundColor: const Color(0xFFFDF9F6),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black87),
        centerTitle: true,
        title: Text(
          model.closet != null ? "Update Closet" : "Create Closet",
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
              padding: const EdgeInsets.all(16.0),
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    DashedCircleImagePicker(
                      onTap: () => model.showImagePickerOptions(context),
                      image: model.imageFilePath,
                      url:
                          model.closet?.image?.original ??
                          model.closet?.defaultImage ??
                          '',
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
                              label: "Closet Name",
                              hint: "e.a. Formal, Casual, To donate",
                              controller: model.textEditingController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Closet name should not be blank';
                                }
                                return null;
                              },
                              maxLines: 1,
                            ),

                            SizedBox(height: 16,),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Choose Theme Color',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontFamily: "PlaywriteUSModern",
                                  color: Colors.black87,
                                ),
                                textAlign: TextAlign.left,
                              ),
                            ),
                            SizedBox(
                              height: 48,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: model.closetColors.length,
                                separatorBuilder: (_, __) =>
                                    const SizedBox(width: 14),
                                itemBuilder: (context, index) {
                                  final color = model.closetColors[index];
                                  final isSelected =
                                      color.id == model.selectedColor?.id;

                                  return GestureDetector(
                                    onTap: () => model.updateColor(color),
                                    child: AnimatedContainer(
                                      duration: const Duration(
                                        milliseconds: 250,
                                      ),
                                      width: 32,
                                      height: 32,
                                      decoration: BoxDecoration(
                                        color: model.fromHex(color.code!),
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: isSelected
                                              ? Color(0xFFFDBA74)
                                              : Colors.grey.shade300,
                                          width: isSelected ? 3 : 1.5,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withValues(
                                              alpha: 0.08,
                                            ),
                                            blurRadius: 6,
                                            offset: const Offset(0, 3),
                                          ),
                                        ],
                                      ),
                                      child: isSelected
                                          ? const Icon(
                                              Icons.check,
                                              color: Colors.white,
                                              size: 20,
                                            )
                                          : null,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    /// Add button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          if (model.closet == null) {
                            model.createCloset(context);
                          } else {
                            model.updateCloset(context);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFDBA74),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          elevation: 3,
                          minimumSize: Size.fromRadius(24),
                        ),
                        child: Text(
                          model.closet == null ? "Create" : 'Update',
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: "PlaywriteUSModern",
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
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
}
