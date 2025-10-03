import 'package:flutter/material.dart';
import 'dart:math';

class DashedOvalPainter extends CustomPainter {
  final double strokeWidth;
  final double gap;
  final double dashLength;
  final Color color;

  DashedOvalPainter({
    this.strokeWidth = 2,
    this.gap = 12,
    this.dashLength = 8,
    this.color = const Color(0x80FDDB89), // beige/gray from screenshot
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final path = Path()..addOval(rect);

    final pathMetrics = path.computeMetrics();
    for (final metric in pathMetrics) {
      double distance = 0.0;
      final totalLength = metric.length;
      while (distance < totalLength) {
        final extractLength = min(dashLength, totalLength - distance);
        final pathSegment = metric.extractPath(distance, distance + extractLength);
        canvas.drawPath(pathSegment, paint);
        distance += dashLength + gap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
