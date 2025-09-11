import 'dart:async';

import 'package:flutter/material.dart';

class WardrobeOpenCloseScreen extends StatefulWidget {
  const WardrobeOpenCloseScreen({super.key});

  @override
  State<WardrobeOpenCloseScreen> createState() =>
      _WardrobeOpenCloseScreenState();
}

class _WardrobeOpenCloseScreenState extends State<WardrobeOpenCloseScreen>
    with TickerProviderStateMixin {
  bool doorsOpen = false;
  late Timer loopTimer;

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
      }
      loopTimer.cancel();
    });
  }

  @override
  void dispose() {
    loopTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const wardrobeWidth = 300.0;
    const wardrobeHeight = 360.0;

    return AspectRatio(
      aspectRatio: 2.5 / 4,
      child: Center(
        child: Container(
          width: wardrobeWidth,
          height: wardrobeHeight,
          decoration: BoxDecoration(
            color: const Color(0xFFFAF6F4),
            border: Border.all(color: Color(0xFFD1C4B7), width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Stack(
            children: [
              // Inside background
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  "assets/onboarding/on_boarding_3.png",
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),

              // Left Door (slides left)
              AnimatedPositioned(
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeInOut,
                left: doorsOpen ? -wardrobeWidth / 2 : 0,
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
                      bottom: BorderSide(color: Color(0xFFD1C4B7), width: 2),
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(12),
                      bottomLeft: Radius.circular(12),
                    ),
                  ),
                ),
              ),

              // Right Door (slides right)
              AnimatedPositioned(
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeInOut,
                right: doorsOpen ? -wardrobeWidth / 2 : 0,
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
                      bottom: BorderSide(color: Color(0xFFD1C4B7), width: 2),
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
      ),
    );
  }
}
