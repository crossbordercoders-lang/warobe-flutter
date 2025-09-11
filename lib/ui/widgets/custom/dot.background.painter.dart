import 'package:flutter/material.dart';

/// Background Painter for dotted pattern
class DotBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const double spacing = 20;
    final paint = Paint()
      ..color = Colors.grey.withValues(alpha: 0.15)
      ..style = PaintingStyle.fill;

    for (double y = 0; y < size.height; y += spacing) {
      for (double x = 0; x < size.width; x += spacing) {
        canvas.drawCircle(Offset(x, y), 2, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
