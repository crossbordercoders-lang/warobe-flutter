import 'dart:async';

import 'package:flutter/material.dart';

class FullImageScreen extends StatefulWidget {
  final String title;
  final String description;
  final String buttonTitle;
  final VoidCallback onDonePress;
  final Color? titleColor;
  final Color? descriptionColor;

  const FullImageScreen({
    super.key,
    required this.title,
    required this.description,
    required this.buttonTitle,
    required this.onDonePress,
    this.titleColor = Colors.black,
    this.descriptionColor = Colors.black54,
  });

  @override
  State<FullImageScreen> createState() => _FullImageScreenState();
}

class _FullImageScreenState extends State<FullImageScreen> {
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

        // Split: 52% wardrobe, 43% text/button, 5% spacing
        final wardrobeHeight = screenHeight * 0.52;
        final spacing = screenHeight * 0.05; // 🔹 space between sections
        final textHeight = screenHeight * 0.43;
        final wardrobeWidth = wardrobeHeight * 0.75;

        return Column(
          children: [
            // 🔹 Wardrobe Animation (55%)
            SizedBox(height: wardrobeHeight),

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
                    // 🔹 slightly more spacing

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
                    // 🔹 more gap before button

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
