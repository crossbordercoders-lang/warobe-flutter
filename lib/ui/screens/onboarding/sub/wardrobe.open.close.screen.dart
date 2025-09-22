import 'dart:async';

import 'package:flutter/material.dart';

class WardrobeOpenCloseScreen extends StatefulWidget {
  final String title;
  final String description;
  final String buttonTitle;
  final VoidCallback onDonePress;
  final Color? titleColor;
  final Color? descriptionColor;

  const WardrobeOpenCloseScreen({
    super.key,
    required this.title,
    required this.description,
    required this.buttonTitle,
    required this.onDonePress,
    this.titleColor = Colors.black,
    this.descriptionColor = Colors.black54,
  });

  @override
  State<WardrobeOpenCloseScreen> createState() =>
      _WardrobeOpenCloseScreenState();
}

class _WardrobeOpenCloseScreenState extends State<WardrobeOpenCloseScreen> {
  bool doorsOpen = false;
  Timer? loopTimer;

  @override
  void initState() {
    super.initState();
    _startLoop();
  }

  void _startLoop() {
    loopTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          doorsOpen = !doorsOpen; // toggle every 2s
        });
        loopTimer?.cancel();
      }
    });
  }

  @override
  void dispose() {
    loopTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenHeight = constraints.maxHeight;
        final screenWidth = constraints.maxWidth;

        // Distribution: 5% top spacer, 55% wardrobe, 40% text/button
        final topSpacing = screenHeight * 0.05;
        final wardrobeHeight = screenHeight * 0.55;
        final textHeight = screenHeight * 0.40;
        final wardrobeWidth = wardrobeHeight * 0.75;

        return Column(
          children: [
            // 🔹 Top Spacer (5%)
            SizedBox(height: topSpacing),

            // 🔹 Wardrobe Animation (55%)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16.0),
              width: wardrobeWidth,
              height: wardrobeHeight,
              child: Stack(
                children: [
                  // Inside background
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      "assets/onboarding/on_boarding_3.png",
                      fit: BoxFit.contain,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  ),
                  // Doors...
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 800),
                    curve: Curves.easeInOut,
                    left: doorsOpen ? -wardrobeWidth / 1.8 : 0,
                    top: 0,
                    child: Container(
                      width: wardrobeWidth / 2,
                      height: wardrobeHeight,
                      decoration: const BoxDecoration(
                        color: Color(0xFFEAE3DD),
                        border: Border(
                          right: BorderSide(color: Color(0xFFD1C4B7), width: 2),
                          top: BorderSide(color: Color(0xFFD1C4B7), width: 2),
                          left: BorderSide(color: Color(0xFFD1C4B7), width: 2),
                          bottom: BorderSide(
                            color: Color(0xFFD1C4B7),
                            width: 2,
                          ),
                        ),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(12),
                          bottomLeft: Radius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 800),
                    curve: Curves.easeInOut,
                    right: doorsOpen ? -wardrobeWidth / 1.8 : 0,
                    top: 0,
                    child: Container(
                      width: wardrobeWidth / 2,
                      height: wardrobeHeight,
                      decoration: const BoxDecoration(
                        color: Color(0xFFEAE3DD),
                        border: Border(
                          left: BorderSide(color: Color(0xFFD1C4B7), width: 2),
                          top: BorderSide(color: Color(0xFFD1C4B7), width: 2),
                          right: BorderSide(color: Color(0xFFD1C4B7), width: 2),
                          bottom: BorderSide(
                            color: Color(0xFFD1C4B7),
                            width: 2,
                          ),
                        ),
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(12),
                          bottomRight: Radius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 🔹 Text + Button Section (40%)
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
