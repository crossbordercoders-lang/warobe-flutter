import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';

class DashedCircleImagePicker extends StatelessWidget {
  const DashedCircleImagePicker({
    super.key,
    required this.onTap,
    required this.image,
    this.url,
  });

  final VoidCallback onTap;

  final String? image;

  final String? url;

  @override
  Widget build(BuildContext context) {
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
              if (image == null) ...{
                if (url == null) ...{
                  Center(
                    child: Icon(
                      Icons.camera_alt_outlined,
                      color: const Color(0xFFD6C7BB),
                      size: 48,
                    ),
                  ),
                } else ...{
                  ClipOval(
                    child: Image.network(
                      url.toString(),
                      fit: BoxFit.cover,
                      width: 160,
                      height: 160,
                      errorBuilder: (context, error, stackTrace) => Center(
                        child: Icon(
                          Icons.camera_alt_outlined,
                          color: const Color(0xFFD6C7BB),
                          size: 48,
                        ),
                      ),
                    ),
                  ),
                },
              } else ...{
                ClipOval(
                  child: Image.file(
                    File(image.toString()),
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
