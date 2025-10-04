import 'dart:math';

import 'package:flutter/material.dart';

class AnimatedDashedHalfOval extends StatefulWidget {
  final bool isTop; // true = top half, false = bottom half
  final double strokeWidth;
  final double dashLength;
  final double gap;
  final Color color;
  final bool shouldAnimate;

  const AnimatedDashedHalfOval({
    super.key,
    required this.isTop,
    this.strokeWidth = 2,
    this.dashLength = 8,
    this.gap = 8,
    this.color = const Color(0xFFD9CFCF), // beige/gray from screenshot
    this.shouldAnimate = false,
  });

  @override
  State<AnimatedDashedHalfOval> createState() => _AnimatedDashedHalfOvalState();
}

class _AnimatedDashedHalfOvalState extends State<AnimatedDashedHalfOval>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    );

    if (widget.shouldAnimate) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant AnimatedDashedHalfOval oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.shouldAnimate && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.shouldAnimate && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        print('constraints 1 ${constraints.maxHeight}');
        print('constraints 1 ${constraints.maxWidth}');

        return AnimatedBuilder(
          animation: _controller,
          builder: (_, _) {
            return CustomPaint(
              painter: _DashedHalfOvalPainter(
                isTop: widget.isTop,
                strokeWidth: widget.strokeWidth,
                dashLength: widget.dashLength,
                gap: widget.gap,
                color: widget.color,
                shift: _controller.value, // animated offset
              ),
              size: Size(constraints.maxWidth, constraints.maxHeight),
            );
          },
        );
      },
    );
  }
}

class _DashedHalfOvalPainter extends CustomPainter {
  final bool isTop;
  final double strokeWidth;
  final double dashLength;
  final double gap;
  final Color color;
  final double shift; // 0.0 → 1.0 rotation progress

  _DashedHalfOvalPainter({
    required this.isTop,
    required this.strokeWidth,
    required this.dashLength,
    required this.gap,
    required this.color,
    required this.shift,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final sizeValue = size.width > size.height ? size.height : size.width;

    final double orbitRadius =
        sizeValue * (size.width <= 360 ? 0.6 : 0.45); // smaller orbit radius

    // Dynamic oval radii
    final double rx = orbitRadius;
    final double ry = orbitRadius * 0.65;

    final rect = Rect.fromCenter(
      center: Offset(size.width / 2, size.height / 2),
      width: rx * 2,
      height: ry * 2,
    );

    // Select arc
    Path path = Path();
    if (isTop) {
      path.addArc(rect, pi, pi); // top half: left → right (π → 2π)
    } else {
      path.addArc(rect, 0, pi); // bottom half: right → left (0 → π)
    }

    final metric = path.computeMetrics().first;
    final totalLength = metric.length;

    // Rotate around arc like a clock
    final animatedOffset = shift * totalLength;

    double distance = animatedOffset;
    while (distance < totalLength + animatedOffset) {
      final start = (distance % totalLength).clamp(0.0, totalLength);
      final end = ((distance + dashLength) % totalLength).clamp(
        0.0,
        totalLength,
      );

      if (end > start) {
        final segment = metric.extractPath(start, end);
        canvas.drawPath(segment, paint);
      }
      distance += dashLength + gap;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
