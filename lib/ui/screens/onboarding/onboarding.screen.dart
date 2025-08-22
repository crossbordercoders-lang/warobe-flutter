import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intro_slider/intro_slider.dart';
import 'package:wardrobe_flutter/app/injections/injector.dart';
import 'package:wardrobe_flutter/app/kernel/routing/app.router.dart';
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

  ButtonStyle myButtonStyle() {
    return ButtonStyle(
      shape: WidgetStateProperty.all<OutlinedBorder>(const StadiumBorder()),
      backgroundColor: WidgetStateProperty.all<Color>(const Color(0x33ffcc5c)),
      overlayColor: WidgetStateProperty.all<Color>(const Color(0x33ffcc5c)),
    );
  }

  List<Widget> generateListCustomTabs() {
    return List.generate(onboardingItems.length, (index) {
      final item = onboardingItems[index];
      return Stack(
        children: [
          /// Background image
          Image.asset(
            item.imagePath,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          Image.asset(
            "assets/onboarding/onboard-gradient.png",
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),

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
                  style: const TextStyle(
                    color: Colors.white,
                    // ✅ Title color white
                    fontSize: 26.0,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Lora',
                  ),
                ),
                const SizedBox(height: 12),

                /// Description
                Text(
                  item.description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      color: Colors.white70,
                      fontFamily: 'Lora',
                      fontWeight: FontWeight.normal,
                      fontSize: 18.0),
                ),
                const SizedBox(height: 20),

                /// Button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {
                      AutoRouter.of(context).push(AuthRoute());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      // ✅ Button background white
                      foregroundColor: Colors.black,
                      // ✅ Text/icon inside button is black
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          30,
                        ), // ✅ Rounded corners
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20, // ✅ Left & right padding = 20
                        vertical: 12,
                      ),
                    ),
                    child: const Text(
                      "Continue",
                      style: TextStyle(
                        fontSize: 20,
                        fontFamily: 'Lora',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 35),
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
      renderSkipBtn: renderSkipBtn(),
      skipButtonStyle: myButtonStyle(),

      // Next button
      renderNextBtn: renderNextBtn(),
      nextButtonStyle: myButtonStyle(),

      // Done button
      renderDoneBtn: renderDoneBtn(),
      onDonePress: onDonePress,
      doneButtonStyle: myButtonStyle(),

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

  OnboardingData({
    required this.imagePath,
    required this.title,
    required this.description,
  });
}

final List<OnboardingData> onboardingItems = [
  OnboardingData(
    imagePath: "assets/onboarding/onboard-0.png",
    title: "Still can’t find your perfect dress style?",
    description:
        "Let our AI analyze your wardrobe and match you with the best looks.",
  ),
  OnboardingData(
    imagePath: "assets/onboarding/onboard-1.png",
    title: "Organize Your Style",
    description:
        "Keep track of your clothing and discover new outfit combinations.",
  ),
  OnboardingData(
    imagePath: "assets/onboarding/onboard-2.png",
    title: "Combine Your Outfits",
    description: "See how your clothes look together instantly.",
  ),
];
