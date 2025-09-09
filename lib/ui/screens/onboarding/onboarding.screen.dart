import 'dart:math';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intro_slider/intro_slider.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/storage.interface.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';

@RoutePage()
class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  late Function goToTab;
  final StorageInterface _localStorage = injector<StorageInterface>();

  Color primaryColor = const Color(0xffffcc5c);
  Color secondColor = const Color(0xff3da4ab);

  void onDonePress() async {
    await _localStorage.save('isTutorialVisited', true);
    NavigationHelper.navigateToLogin(context);
  }

  void onTabChangeCompleted(index) {
    debugPrint("onTabChangeCompleted, index: $index");
  }

  Widget renderNextBtn() {
    return Icon(Icons.navigate_next, color: primaryColor, size: 35.0);
  }

  Widget renderDoneBtn() {
    return Icon(Icons.done, color: primaryColor);
  }

  Widget renderSkipBtn() {
    return Icon(Icons.skip_next, color: primaryColor);
  }

  List<Widget> generateListCustomTabs() {
    return List.generate(onboardingItems.length, (index) {
      final item = onboardingItems[index];
      return Stack(
        children: [
          /// Background image
          if (index != 1) ...{
            Image.asset(
              item.imagePath,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
          } else ...{
            Image.asset(
              'assets/images/bg.png',
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
            OutfitGeneratorScreen(),
          },

          /// Bottom content
          Positioned(
            bottom: 40,
            left: 20,
            right: 20,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                /// Title
                Text(
                  item.title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: item.titleColor,
                    fontSize: 26.0,
                    fontWeight: FontWeight.normal,
                    fontFamily: 'PlaywriteUSTrad',
                  ),
                ),
                const SizedBox(height: 12),

                /// Description
                Text(
                  item.description,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: item.descriptionColor,
                    fontFamily: 'PlaywriteUSModern',
                    fontWeight: FontWeight.normal,
                    fontSize: 18.0,
                  ),
                ),
                const SizedBox(height: 20),

                /// Button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: onDonePress,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFF5C587),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                    ),
                    child: Text(
                      item.buttonTitle,
                      style: TextStyle(
                        fontSize: 20,
                        fontFamily: 'PlaywriteUSModern',
                        fontWeight: FontWeight.bold,
                        color: Colors.white, // 👈 dynamic
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 35),
              ],
            ),
          ),
        ],
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return IntroSlider(
      // Skip button
      renderSkipBtn: SizedBox(),
      skipButtonStyle: const ButtonStyle(
        overlayColor: WidgetStatePropertyAll(Colors.transparent),
        backgroundColor: WidgetStatePropertyAll(Colors.transparent),
        shadowColor: WidgetStatePropertyAll(Colors.transparent),
      ),

      // Next button
      renderNextBtn: SizedBox(),
      nextButtonStyle: const ButtonStyle(
        overlayColor: WidgetStatePropertyAll(Colors.transparent),
        backgroundColor: WidgetStatePropertyAll(Colors.transparent),
        shadowColor: WidgetStatePropertyAll(Colors.transparent),
      ),
      onNextPress: null,

      // Done button
      renderDoneBtn: SizedBox(),
      doneButtonStyle: const ButtonStyle(
        overlayColor: WidgetStatePropertyAll(Colors.transparent),
        backgroundColor: WidgetStatePropertyAll(Colors.transparent),
        shadowColor: WidgetStatePropertyAll(Colors.transparent),
      ),

      // Indicator
      indicatorConfig: const IndicatorConfig(
        colorIndicator: Color(0xffffcc5c),
        sizeIndicator: 13.0,
        typeIndicatorAnimation: TypeIndicatorAnimation.sizeTransition,
      ),

      // Custom tabs
      listCustomTabs: generateListCustomTabs(),
      backgroundColorAllTabs: Colors.white,
      refFuncGoToTab: (refFunc) {
        goToTab = refFunc;
      },

      // Behavior
      scrollPhysics: const BouncingScrollPhysics(),
      onTabChangeCompleted: onTabChangeCompleted,
    );
  }
}

class OnboardingData {
  final String imagePath;
  final String title;
  final String description;
  final String buttonTitle;

  final Color? titleColor;
  final Color? descriptionColor;

  OnboardingData({
    required this.imagePath,
    required this.title,
    required this.description,
    required this.buttonTitle,
    required this.titleColor,
    required this.descriptionColor,
  });
}

final List<OnboardingData> onboardingItems = [
  OnboardingData(
    imagePath: "assets/onboarding/onboard-0.png",
    title: "Still can’t find your perfect dress style?",
    description:
        "Let our AI analyze your wardrobe and match you with the best looks.",
    buttonTitle: "Continue",
    titleColor: Color(0xFF333333),
    descriptionColor: Color(0xFF6B7280),
  ),
  OnboardingData(
    imagePath: "assets/onboarding/ob_boarding_2.png",
    title: "Create Outfits Instantly",
    description:
        "Our Style Generator mixes your wardrobe to give you new outfit ideas every day.",
    buttonTitle: "Continue",
    titleColor: Color(0xFF333333),
    descriptionColor: Color(0xFF6B7280),
  ),
  OnboardingData(
    imagePath: "assets/onboarding/onboard-1.png",
    title: "Organize Your Style",
    description:
        "Keep track of your clothing and discover new outfit combinations.",
    buttonTitle: "Get Started",
    titleColor: Color(0xFF333333),
    descriptionColor: Color(0xFF6B7280),
  ),
];

class OutfitGeneratorScreen extends StatefulWidget {
  const OutfitGeneratorScreen({super.key});

  @override
  State<OutfitGeneratorScreen> createState() => _OutfitGeneratorScreenState();
}

class _OutfitGeneratorScreenState extends State<OutfitGeneratorScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  final List<String> outfitIcons = [
    "👕", // shirt
    "👖", // pants
    "👗", // dress
    "👜", // bag
    "🕶️", // sunglasses
    "👟", // shoes
    "👒", // hat
    "🩳", // shorts
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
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
