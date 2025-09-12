import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intro_slider/intro_slider.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/storage.interface.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/ui/screens/onboarding/sub/outfit.generator.screen.dart';
import 'package:wardrobe_flutter/ui/screens/onboarding/sub/wardrobe.open.close.screen.dart';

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

  void onDonePress(BuildContext context) async {
    await _localStorage.save('isTutorialVisited', true);
    if (context.mounted) {
      NavigationHelper.navigateToLogin(context);
    }
  }

  void onTabChangeCompleted(int index) {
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
          if (index == 0) ...{
            Image.asset(
              item.imagePath,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
          } else if (index == 1) ...{
            Image.asset(
              'assets/images/bg.png',
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
            OutfitGeneratorScreen(),
          } else ...{
            Image.asset(
              'assets/images/bg.png',
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
            WardrobeOpenCloseScreen(),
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
                    onPressed: () => onDonePress(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFFDBA74),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      elevation: 3,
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
