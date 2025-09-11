import 'dart:math';

import 'package:flutter/material.dart';

class OutfitGeneratorScreen extends StatefulWidget {
  const OutfitGeneratorScreen({super.key});

  @override
  State<OutfitGeneratorScreen> createState() => _OutfitGeneratorScreenState();
}

class _OutfitGeneratorScreenState extends State<OutfitGeneratorScreen>
    with SingleTickerProviderStateMixin {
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

  // @override
  // void initState() {
  //   super.initState();
  //   _controller = AnimationController(
  //     vsync: this,
  //     duration: const Duration(seconds: 10),
  //   )..repeat();
  // }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    );

    // 🔄 Play animation once (one full rotation)
    _controller.forward();
  }


  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildRotatingItem(double angle, String icon) {
    final double radius = 140; // distance from center
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final double rotation = angle + (_controller.value * 2 * pi);
        final double x = radius * cos(rotation);
        final double y = radius * sin(rotation);

        return Transform.translate(offset: Offset(x, y), child: child);
      },
      child: Container(
        width: 60,
        height: 60,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: const Offset(2, 2),
            ),
          ],
        ),
        child: Text(icon, style: const TextStyle(fontSize: 28)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 2.5 / 4,
      child: Center(
        child: SizedBox(
          width: 375,
          height: 375,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Circular rotating items
              ...List.generate(outfitIcons.length, (index) {
                final angle = (2 * pi / outfitIcons.length) * index;
                return _buildRotatingItem(angle, outfitIcons[index]);
              }),

              // Center circle
              Container(
                width: 160,
                height: 160,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(2, 2),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: const Text(
                  "Generate\nOutfit",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w400,
                    fontFamily: "PlaywriteUSModern",
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
