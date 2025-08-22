import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  @override
  void initState() {
    super.initState();

    // Add delay before redirecting
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        NavigationHelper.navigateToOnBoarding(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Lottie.asset(
          'assets/lottie/fitting.json',
          fit: BoxFit.contain,
          repeat: true,
        ),
      ),
    );
  }
}

