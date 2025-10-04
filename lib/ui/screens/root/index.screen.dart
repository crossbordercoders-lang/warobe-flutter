import 'package:auto_route/auto_route.dart';
import 'package:floaty_nav_bar/floaty_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:wardrobe_flutter/app/kernel/routing/app.router.dart';
import 'package:wardrobe_flutter/core/consts/app.screen.codes.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/main.viewmodel.dart';
import 'package:wardrobe_flutter/ui/screens/wrapper/global.wrapper.dart';

@RoutePage()
class RootScreen extends StatelessWidget {
  const RootScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MainViewModel.buildWithProvider(
      builder: (_, _) {
        return RootScreenBody();
      },
    );
  }
}

class RootScreenBody extends StatelessWidget {
  const RootScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    MainViewModel model = MainViewModel.provide(context);

    return AutoTabsScaffold(
      routes: const [
        HomeRoute(),
        MyClosetsRoute(),
        WardrobeRoute(),
        ProfileRoute(),
      ],
      bottomNavigationBuilder: (context, tabsRouter) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final isSmall = constraints.maxWidth <= 360;

            return FloatyNavBar(
              selectedTab: tabsRouter.activeIndex,
              gap: 6,
              tabs: [
                FloatyTab(
                  margin: EdgeInsets.zero,
                  selectedColor: const Color(0xFFFDBA74),
                  isSelected: tabsRouter.activeIndex == 0,
                  title: 'Home',
                  icon: Icon(
                    MdiIcons.homeOutline,
                    size: isSmall ? 20 : 22,
                    color: tabsRouter.activeIndex == 0
                        ? Colors.white
                        : Colors.black,
                  ),
                  onTap: () {
                    tabsRouter.setActiveIndex(0);
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      FloatingTextController.textNotifier.value =
                          AppScreenCodes.hme001;
                    });
                  },
                ).copyWith(
                  titleStyle: TextStyle(
                    color: tabsRouter.activeIndex == 0
                        ? const Color(0xFFFDBA74)
                        : Colors.black,
                    fontFamily: "PlaywriteUSModern",
                    fontSize: isSmall ? 7.5 : 9, // smaller on narrow screens
                  ),
                ),
                FloatyTab(
                  margin: EdgeInsets.zero,
                  selectedColor: const Color(0xFFFDBA74),
                  isSelected: tabsRouter.activeIndex == 1,
                  title: 'Closet',
                  icon: Icon(
                    MdiIcons.wardrobeOutline,
                    size: isSmall ? 20 : 22,
                    color: tabsRouter.activeIndex == 1
                        ? Colors.white
                        : Colors.black,
                  ),
                  onTap: () {
                    tabsRouter.setActiveIndex(1);
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      FloatingTextController.textNotifier.value =
                          AppScreenCodes.clo001;
                    });
                  },
                  floatyActionButton: FloatyActionButton(
                    icon: Icon(MdiIcons.creationOutline, color: Colors.white),
                    backgroundColor: const Color(0xFFFDBA74),
                    onTap: () {
                      model.navigateToCreateOutfit(context);
                    },
                  ),
                ).copyWith(
                  titleStyle: TextStyle(
                    color: tabsRouter.activeIndex == 1
                        ? const Color(0xFFFDBA74)
                        : Colors.black,
                    fontFamily: "PlaywriteUSModern",
                    fontSize: isSmall ? 7.5 : 9, // smaller on narrow screens
                  ),
                ),
                FloatyTab(
                  margin: EdgeInsets.zero,
                  selectedColor: const Color(0xFFFDBA74),
                  isSelected: tabsRouter.activeIndex == 2,
                  title: 'Items',
                  icon: Icon(
                    MdiIcons.tshirtCrewOutline,
                    size: isSmall ? 20 : 22,
                    color: tabsRouter.activeIndex == 2
                        ? Colors.white
                        : Colors.black,
                  ),
                  onTap: () {
                    tabsRouter.setActiveIndex(2);
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      FloatingTextController.textNotifier.value =
                          AppScreenCodes.itm001;
                    });
                  },
                  floatyActionButton: FloatyActionButton(
                    icon: Icon(MdiIcons.creationOutline, color: Colors.white),
                    backgroundColor: const Color(0xFFFDBA74),
                    onTap: () {
                      model.navigateToCreateOutfit(context);
                    },
                  ),
                ).copyWith(
                  titleStyle: TextStyle(
                    color: tabsRouter.activeIndex == 20
                        ? const Color(0xFFFDBA74)
                        : Colors.black,
                    fontFamily: "PlaywriteUSModern",
                    fontSize: isSmall ? 7.5 : 9, // smaller on narrow screens
                  ),
                ),
                FloatyTab(
                  margin: EdgeInsets.zero,
                  selectedColor: const Color(0xFFFDBA74),
                  isSelected: tabsRouter.activeIndex == 3,
                  title: 'Account',
                  icon: Icon(
                    MdiIcons.accountOutline,
                    size: isSmall ? 20 : 22,
                    color: tabsRouter.activeIndex == 3
                        ? Colors.white
                        : Colors.black,
                  ),
                  onTap: () {
                    tabsRouter.setActiveIndex(3);
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      FloatingTextController.textNotifier.value =
                          AppScreenCodes.pro001;
                    });
                  },
                ).copyWith(
                  titleStyle: TextStyle(
                    color: tabsRouter.activeIndex == 3
                        ? const Color(0xFFFDBA74)
                        : Colors.black,
                    fontFamily: "PlaywriteUSModern",
                    fontSize: isSmall ? 7.5 : 9, // smaller on narrow screens
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
