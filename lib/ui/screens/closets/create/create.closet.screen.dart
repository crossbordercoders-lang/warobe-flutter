import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/closet.create..viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/circle.image.picker.dart';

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
                            _buildTextField(
                              "Closet Name",
                              "e.a. Formal, Casual, To donate",
                              model.textEditingController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Closet name should not be blank';
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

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
              borderSide: BorderSide(color: Colors.white),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.white),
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
}
