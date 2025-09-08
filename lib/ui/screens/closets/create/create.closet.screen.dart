import 'dart:io';
import 'dart:ui';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/closet.create..viewmodel.dart';

@RoutePage()
class CreateClosetScreen extends StatelessWidget {
  const CreateClosetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ClosetCreateViewModel.buildWithProvider(
      builder: (_, _) {
        return _CreateCloset();
      },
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
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => AutoRouter.of(context).pop(),
        ),
        iconTheme: IconThemeData(color: Colors.black),
        centerTitle: true,
        title: const Text(
          "Create Closet",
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
                onTap: () => model.showImagePickerOptions(context),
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
                            return 'Close name should not be blank';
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
                    model.createCloset(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF5C587),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  child: const Text(
                    "Create",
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
}

class DashedCircleImagePicker extends StatelessWidget {
  const DashedCircleImagePicker({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    ClosetCreateViewModel model = ClosetCreateViewModel.provide(context);

    return Center(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 160,
          height: 160,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            border: Border.all(
              color: const Color(0xFFD6C7BB), // light brown border
              width: 2,
              style: BorderStyle.solid, // Use solid first
            ),
          ),
          child: Stack(
            children: [
              // Dashed effect
              Positioned.fill(
                child: CustomPaint(painter: DashedBorderPainter()),
              ),

              // Camera Icon
              if (model.imageFilePath == null) ...{
                Center(
                  child: Icon(
                    Icons.camera_alt_outlined,
                    color: const Color(0xFFD6C7BB),
                    size: 48,
                  ),
                ),
              } else ...{
                ClipOval(
                  child: Image.file(
                    File(model.imageFilePath.toString()),
                    fit: BoxFit.cover,
                    width: 160,
                    height: 160,
                  ),
                ),
              },
            ],
          ),
        ),
      ),
    );
  }
}

class DashedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = const Color(0xFFD6C7BB)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    const double dashWidth = 6;
    const double dashSpace = 4;

    final double radius = size.width / 2;
    final Path path = Path()
      ..addOval(
        Rect.fromCircle(center: Offset(radius, radius), radius: radius),
      );

    final PathMetrics pathMetrics = path.computeMetrics();
    for (final PathMetric pathMetric in pathMetrics) {
      double distance = 0.0;
      while (distance < pathMetric.length) {
        final double nextDistance = distance + dashWidth;
        canvas.drawPath(pathMetric.extractPath(distance, nextDistance), paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
