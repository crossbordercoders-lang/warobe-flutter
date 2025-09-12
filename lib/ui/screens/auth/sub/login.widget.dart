import 'package:flutter/material.dart';

class LoginWidget extends StatefulWidget {
  const LoginWidget({super.key});

  @override
  State<LoginWidget> createState() => _LoginWidgetState();
}

class _LoginWidgetState extends State<LoginWidget>
    with TickerProviderStateMixin {
  late AnimationController _textController;
  late Animation<double> _textAnimation;
  late AnimationController _taglineController;
  late Animation<double> _taglineAnimation;

  @override
  void initState() {
    super.initState();

    // Text animation (waRobe)
    _textController = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    );
    _textAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeInOut),
    );

    // Tagline animation
    _taglineController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _taglineAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _taglineController, curve: Curves.easeInOut),
    );

    // Start the animations
    _textController.forward();
    Future.delayed(const Duration(seconds: 1), () {
      _taglineController.forward();
    });

    // Optional: redirect to another screen after animation
    Future.delayed(const Duration(milliseconds: 3500), () {
      // Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginScreen()));
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    _taglineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedBuilder(
            animation: _textAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: _textAnimation.value,
                child: Opacity(
                  opacity: _textAnimation.value.clamp(0.0, 1.0),
                  child: RichText(
                    text: const TextSpan(
                      children: [
                        TextSpan(
                          text: 'wa',
                          style: TextStyle(
                            fontFamily: 'PlayfairDisplay',
                            fontSize: 60,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFFF97316),
                          ),
                        ),
                        TextSpan(
                          text: 'R',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w700,
                            fontStyle: FontStyle.italic,
                            fontSize: 60,
                            color: Color(0xFFF97316),
                          ),
                        ),
                        TextSpan(
                          text: 'obe',
                          style: TextStyle(
                            fontFamily: 'PlayfairDisplay',
                            fontSize: 60,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFFF97316),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 16),
          FadeTransition(
            opacity: _taglineAnimation,
            child: const Text(
              'Your AI Stylist & Closet',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 18,
                color: Color(0xFFFDBA74),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
