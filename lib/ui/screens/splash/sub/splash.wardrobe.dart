import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

class WardrobeSplash extends StatefulWidget {
  const WardrobeSplash({super.key});

  @override
  State<WardrobeSplash> createState() => _WardrobeSplashState();
}

class _WardrobeSplashState extends State<WardrobeSplash>
    with TickerProviderStateMixin {
  bool doorsOpen = false;
  bool showText = false;

  late final AnimationController leftDoorController;
  late final AnimationController rightDoorController;
  late final AnimationController textController;

  @override
  void initState() {
    super.initState();

    leftDoorController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    rightDoorController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );

    // Start animation sequence after 2s
    Timer(const Duration(seconds: 1), () {
      leftDoorController.forward();
      rightDoorController.forward();

      // Show text after doors open
      Future.delayed(const Duration(seconds: 1), () {
        textController.forward();
      });
    });
  }

  @override
  void dispose() {
    leftDoorController.dispose();
    rightDoorController.dispose();
    textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final wardrobeWidth = MediaQuery.of(context).size.width;
    final wardrobeHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFFFFF7ED),
      body: Center(
        child: Container(
          width: wardrobeWidth,
          height: wardrobeHeight,
          decoration: BoxDecoration(
            color: const Color(0xFFFFEDD5),
            borderRadius: BorderRadius.circular(24),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 12,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Center Text + Tagline
              Center(
                child: FadeTransition(
                  opacity: textController,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Text.rich(
                        TextSpan(
                          text: "wa",
                          style: TextStyle(
                            fontFamily: "Playfair Display",
                            fontSize: 40,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFFF97316),
                          ),
                          children: [
                            TextSpan(
                              text: "R",
                              style: TextStyle(
                                fontFamily: "Poppins",
                                fontStyle: FontStyle.italic,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            TextSpan(text: "obe"),
                          ],
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Your AI Stylist & Closet.",
                        style: TextStyle(
                          fontFamily: "Poppins",
                          fontSize: 16,
                          color: Color(0xFFFB923C),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Left Door
              AnimatedBuilder(
                animation: leftDoorController,
                builder: (context, child) {
                  final angle =
                      -pi / 2.2 * leftDoorController.value; // rotate open
                  return Transform(
                    alignment: Alignment.centerLeft,
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.001)
                      ..rotateY(angle),
                    child: child,
                  );
                },
                child: Container(
                  width: wardrobeWidth / 2,
                  height: wardrobeHeight,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFDBA74),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(24),
                      bottomLeft: Radius.circular(24),
                    ),
                  ),
                ),
              ),

              // Right Door
              AnimatedBuilder(
                animation: rightDoorController,
                builder: (context, child) {
                  final angle =
                      pi / 2.2 * rightDoorController.value; // rotate open
                  return Align(
                    alignment: Alignment.centerRight,
                    child: Transform(
                      alignment: Alignment.centerRight,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001)
                        ..rotateY(angle),
                      child: child,
                    ),
                  );
                },
                child: Container(
                  width: wardrobeWidth / 2,
                  height: wardrobeHeight,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFDBA74),
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(24),
                      bottomRight: Radius.circular(24),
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
