import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intro_slider/intro_slider.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/storage.interface.dart';
import 'package:wardrobe_flutter/core/consts/app.screen.codes.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/ui/screens/onboarding/sub/full.image.screen.dart';
import 'package:wardrobe_flutter/ui/screens/onboarding/sub/outfit.generator.screen.dart';
import 'package:wardrobe_flutter/ui/screens/onboarding/sub/wardrobe.open.close.screen.dart';
import 'package:wardrobe_flutter/ui/screens/wrapper/global.wrapper.dart';

@RoutePage()
class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  late Function goToTab;
  final StorageInterface _localStorage = injector<StorageInterface>();
  int index = 0;

  void onDonePress(BuildContext context) async {
    await _localStorage.save('isTutorialVisited', true);
    if (context.mounted) {
      NavigationHelper.navigateToLogin(context);
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FloatingTextController.textNotifier.value = AppScreenCodes.onb002;
    });
  }

  void onTabChangeCompleted(int index) {
    debugPrint('index $index');
    setState(() {
      this.index = index;
    });
    // update notifier safely
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FloatingTextController.textNotifier.value = index == 0
          ? AppScreenCodes.onb002
          : index == 1
          ? AppScreenCodes.onb003
          : AppScreenCodes.onb004;
    });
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

            FullImageScreen(
              title: item.title,
              description: item.description,
              buttonTitle: item.buttonTitle,
              descriptionColor: item.descriptionColor,
              titleColor: item.titleColor,
              onDonePress: () {
                goToTab(1);
              },
            ),
          } else if (index == 1) ...{
            Image.asset(
              'assets/images/bg.png',
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
            OutfitGeneratorScreen(
              title: item.title,
              description: item.description,
              buttonTitle: item.buttonTitle,
              descriptionColor: item.descriptionColor,
              titleColor: item.titleColor,
              onDonePress: () {
                goToTab(2);
              },
            ),
          } else ...{
            Image.asset(
              'assets/images/bg.png',
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
            WardrobeOpenCloseScreen(
              title: item.title,
              description: item.description,
              buttonTitle: item.buttonTitle,
              descriptionColor: item.descriptionColor,
              titleColor: item.titleColor,
              onDonePress: () {
                onDonePress(context);
              },
            ),
          },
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
        colorIndicator: Color(0xFFFDBA74),
        sizeIndicator: 8.0,
        typeIndicatorAnimation: TypeIndicatorAnimation.sizeTransition,
      ),

      // Custom tabs
      listCustomTabs: generateListCustomTabs(),
      backgroundColorAllTabs: Colors.transparent,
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
    title: "Organize Your Closets",
    description: "Create and manage your virtual closets with ease.",
    buttonTitle: "Get Started",
    titleColor: Color(0xFF333333),
    descriptionColor: Color(0xFF6B7280),
  ),
];
