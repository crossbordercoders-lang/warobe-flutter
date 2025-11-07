import 'dart:math';

import 'package:flutter/material.dart';

class Loader extends StatefulWidget {
  const Loader({super.key});

  @override
  State<Loader> createState() => _LoaderState();
}

class _LoaderState extends State<Loader> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  final List<String> outfitIcons = [
    "🕶️", // sunglasses
    "👟", // shoes
    "👒", // hat
    "🩳", // shorts
    "👕", // shirt
    "👖", // pants
    "👗", // dress
    "👜", // bag
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat(); // 🔄 keep rotating for loader
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildRotatingItem(double angle, String icon) {
    final double radius = 65; // distance from center (fits inside 150x150)
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final double rotation = angle + (_controller.value * 2 * pi);
        final double x = radius * cos(rotation);
        final double y = radius * sin(rotation);

        return Transform.translate(offset: Offset(x, y), child: child);
      },
      child: Container(
        width: 30,
        height: 30,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: const Offset(2, 2),
            ),
          ],
        ),
        child: Text(icon, style: const TextStyle(fontSize: 18)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      height: 150,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Circular rotating items
          ...List.generate(outfitIcons.length, (index) {
            final angle = (2 * pi / outfitIcons.length) * index;
            return _buildRotatingItem(angle, outfitIcons[index]);
          }),

          // Center circle
          Visibility(
            visible: false,
            child: Container(
              width: 70,
              height: 70,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(2, 2),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: const Text(
                "Loading...",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  fontFamily: "PlaywriteUSModern",
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
