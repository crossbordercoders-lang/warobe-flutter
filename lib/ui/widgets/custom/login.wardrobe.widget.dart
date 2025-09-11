import 'dart:async';

import 'package:flutter/material.dart';

class LoginWardrobe extends StatefulWidget {
  const LoginWardrobe({super.key});

  @override
  State<LoginWardrobe> createState() => _LoginWardrobeState();
}

class _LoginWardrobeState extends State<LoginWardrobe> {
  bool _open = false;

  @override
  void initState() {
    super.initState();

    // Start animation after 2s
    Timer(const Duration(seconds: 2), () {
      setState(() {
        _open = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 300,
        height: 380,
        decoration: BoxDecoration(
          color: Colors.white,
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
            // Background & Text
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFFEDD5), Color(0xFFFFFBEB)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedOpacity(
                        opacity: _open ? 1 : 0,
                        duration: const Duration(seconds: 2),
                        curve: Curves.easeInOut,
                        child: Text.rich(
                          TextSpan(
                            children: [
                              const TextSpan(
                                text: "wa",
                                style: TextStyle(
                                  fontFamily: "Playfair Display",
                                  fontSize: 40,
                                  color: Color(0xFFF97316),
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              TextSpan(
                                text: "R",
                                style: TextStyle(
                                  fontFamily: "Poppins",
                                  fontSize: 40,
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FontStyle.italic,
                                  color: const Color(0xFFF97316),
                                ),
                              ),
                              const TextSpan(
                                text: "obe",
                                style: TextStyle(
                                  fontFamily: "Playfair Display",
                                  fontSize: 40,
                                  color: Color(0xFFF97316),
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      AnimatedOpacity(
                        opacity: _open ? 1 : 0,
                        duration: const Duration(seconds: 2),
                        curve: Curves.easeInOut,
                        child: const Text(
                          "Your AI Stylist & Closet.",
                          style: TextStyle(
                            fontFamily: "Poppins",
                            fontSize: 14,
                            color: Color(0xFFFB923C),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Left Door
            AnimatedPositioned(
              duration: const Duration(seconds: 2),
              curve: Curves.easeInOut,
              left: _open ? -150 : 0,
              top: 0,
              bottom: 0,
              width: 150,
              child: Container(
                decoration: const BoxDecoration(color: Color(0xFFFDBA74)),
              ),
            ),

            // Right Door
            AnimatedPositioned(
              duration: const Duration(seconds: 2),
              curve: Curves.easeInOut,
              right: _open ? -150 : 0,
              top: 0,
              bottom: 0,
              width: 150,
              child: Container(
                decoration: const BoxDecoration(color: Color(0xFFFDBA74)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
