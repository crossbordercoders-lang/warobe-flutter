import 'dart:math';

import 'package:flutter/material.dart';

class OutfitGeneratorScreen extends StatefulWidget {
  final String title;
  final String description;
  final String buttonTitle;
  final Color? titleColor;
  final Color? descriptionColor;
  final VoidCallback onDonePress;

  const OutfitGeneratorScreen({
    super.key,
    required this.title,
    required this.description,
    required this.buttonTitle,
    required this.onDonePress,
    this.titleColor = Colors.black,
    this.descriptionColor = Colors.black54,
  });

  @override
  State<OutfitGeneratorScreen> createState() => _OutfitGeneratorScreenState();
}

class _OutfitGeneratorScreenState extends State<OutfitGeneratorScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  final List<String> outfitIcons = [
    "🕶️",
    "👟",
    "👒",
    "🩳",
    "👕",
    "👖",
    "👗",
    "👜",
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..forward(); // play once
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildRotatingItem(
    double angle,
    String icon,
    double radius,
    double screenWidth,
  ) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final rotation = angle + (_controller.value * 2 * pi);
        final x = radius * cos(rotation);
        final y = radius * sin(rotation);
        return Transform.translate(offset: Offset(x, y), child: child);
      },
      child: Container(
        width: screenWidth <= 360 ? 50 : 60,
        height: screenWidth <= 360 ? 50 : 60,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(2, 2),
            ),
          ],
        ),
        child: Text(
          icon,
          style: const TextStyle(fontSize: 24),
        ), // reduced from 28
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenHeight = constraints.maxHeight;
        final screenWidth = constraints.maxWidth;

        // Split similar to wardrobe screen
        final generatorHeight = screenHeight * 0.52; // top
        final spacing = screenHeight * 0.05; // gap
        final textHeight = screenHeight * 0.43; // bottom

        final isSmall = screenWidth <= 360;

        final circleSize = generatorHeight * (isSmall ? 0.35 : 0.3);
        final radius = generatorHeight * (isSmall ? 0.35 : 0.3);

        return Column(
          children: [
            // 🔹 Outfit Generator Animation (52%)
            SizedBox(
              height: generatorHeight,
              child: Center(
                child: Padding(
                  padding: EdgeInsets.only(
                    top: screenHeight * 0.1,
                  ), // top spacing
                  child: SizedBox(
                    width: screenWidth * 0.8,
                    height: generatorHeight,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Rotating items
                        ...List.generate(outfitIcons.length, (index) {
                          final angle = (2 * pi / outfitIcons.length) * index;
                          return _buildRotatingItem(
                            angle,
                            outfitIcons[index],
                            radius,
                            screenWidth,
                          );
                        }),

                        // Center circle
                        Container(
                          width: circleSize,
                          height: circleSize,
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
                              fontSize: 18,
                              // reduced from 22
                              fontWeight: FontWeight.w400,
                              fontFamily: "PlaywriteUSModern",
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // 🔹 Spacer (5%)
            SizedBox(height: spacing),

            // 🔹 Text + Button Section (43%)
            SizedBox(
              height: textHeight,
              width: screenWidth,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    /// Title
                    Text(
                      widget.title,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: widget.titleColor,
                        fontSize: screenHeight * 0.03,
                        fontWeight: FontWeight.normal,
                        fontFamily: 'PlaywriteUSTrad',
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.02),

                    /// Description
                    Text(
                      widget.description,
                      textAlign: TextAlign.center,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: widget.descriptionColor,
                        fontFamily: 'PlaywriteUSModern',
                        fontWeight: FontWeight.normal,
                        fontSize: screenHeight * 0.022,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.03),

                    /// Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: widget.onDonePress,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFDBA74),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          minimumSize: Size.fromRadius(24),
                          elevation: 3,
                        ),
                        child: Text(
                          widget.buttonTitle,
                          style: TextStyle(
                            fontSize: screenHeight * 0.02,
                            fontFamily: 'PlaywriteUSModern',
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.05),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
