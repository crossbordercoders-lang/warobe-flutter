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
  late AnimationController _leftDoorController;
  late AnimationController _rightDoorController;
  late Animation<double> _leftDoorAnimation;
  late Animation<double> _rightDoorAnimation;

  bool _showContent = false;
  bool _showCTA = false;

  @override
  void initState() {
    super.initState();

    _leftDoorController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _rightDoorController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _leftDoorAnimation = Tween<double>(begin: 0, end: -120 * pi / 180).animate(
      CurvedAnimation(parent: _leftDoorController, curve: Curves.easeInOut),
    );

    _rightDoorAnimation = Tween<double>(begin: 0, end: 120 * pi / 180).animate(
      CurvedAnimation(parent: _rightDoorController, curve: Curves.easeInOut),
    );

    // Sequence of animations like in the HTML
    Timer(const Duration(milliseconds: 500), () {
      _leftDoorController.forward();
      _rightDoorController.forward();
    });

    Timer(const Duration(milliseconds: 1200), () {
      setState(() => _showContent = true);
    });

    Timer(const Duration(milliseconds: 1700), () {
      setState(() => _showCTA = true);
    });
  }

  @override
  void dispose() {
    _leftDoorController.dispose();
    _rightDoorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 320,
        height: 550,
        decoration: BoxDecoration(
          color: const Color(0xFFFFFBF5),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedOpacity(
                    opacity: _showContent ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 500),
                    child: Column(
                      children: const [
                        Text(
                          "waRobe",
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFEA580C),
                            // orange-600
                            fontFamily: 'Poppins',
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Your AI Stylist & Closet.",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ), // CTA button

            // Left door
            AnimatedBuilder(
              animation: _leftDoorAnimation,
              builder: (context, child) {
                return Transform(
                  alignment: Alignment.centerLeft,
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.001)
                    ..rotateY(_leftDoorAnimation.value),
                  child: child,
                );
              },
              child: _buildDoor(isLeft: true),
            ),

            // Right door
            AnimatedBuilder(
              animation: _rightDoorAnimation,
              builder: (context, child) {
                return Transform(
                  alignment: Alignment.centerRight,
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.001)
                    ..rotateY(_rightDoorAnimation.value),
                  child: child,
                );
              },
              child: _buildDoor(isLeft: false),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDoor({required bool isLeft}) {
    return Align(
      alignment: isLeft ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        width: 160,
        height: 550,
        decoration: BoxDecoration(
          color: const Color(0xFFF97316),
          border: Border.all(color: const Color(0xFFFDBA74), width: 8),
          borderRadius: BorderRadius.only(
            topLeft: isLeft ? const Radius.circular(9999) : Radius.zero,
            bottomLeft: isLeft ? const Radius.circular(24) : Radius.zero,
            topRight: !isLeft ? const Radius.circular(9999) : Radius.zero,
            bottomRight: !isLeft ? const Radius.circular(24) : Radius.zero,
          ),
        ),
        child: Align(
          alignment: isLeft ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            width: 8,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFFB923C),
              borderRadius: BorderRadius.circular(9999),
            ),
          ),
        ),
      ),
    );
  }
}
