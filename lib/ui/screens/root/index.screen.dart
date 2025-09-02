import 'package:auto_route/auto_route.dart';
import 'package:floaty_nav_bar/floaty_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/app/kernel/routing/app.router.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/main.viewmodel.dart';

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
        WardrobeRoute(),
        MyOutfitRoute(),
        ProfileRoute(),
      ],
      bottomNavigationBuilder: (context, tabsRouter) {
        return LayoutBuilder(
          builder: (context, constraints) {
            print('constraints.maxWidth ${constraints.maxWidth}');

            final isSmall = constraints.maxWidth <= 360;

            return FloatyNavBar(
              selectedTab: tabsRouter.activeIndex,
              gap: 4,
              tabs: [
                FloatyTab(
                  margin: EdgeInsets.zero,
                  selectedColor: const Color(0xFFF3B772),
                  isSelected: tabsRouter.activeIndex == 0,
                  title: 'Home',
                  titleStyle: TextStyle(
                    color: tabsRouter.activeIndex == 0
                        ? const Color(0xFFF3B772)
                        : Colors.black,
                    fontFamily: "PlaywriteUSTrad",
                    fontSize: isSmall ? 7.5 : 9, // smaller on narrow screens
                  ),
                  icon: Image.asset(
                    "assets/tabbar/home_icon.png",
                    width: isSmall ? 20 : 22,
                    height: isSmall ? 20 : 22,
                    color: tabsRouter.activeIndex == 0
                        ? Colors.white
                        : Colors.black,
                  ),
                  onTap: () => tabsRouter.setActiveIndex(0),
                  floatyActionButton: FloatyActionButton(
                    icon: Icon(Icons.add),
                    onTap: () {
                      model.navigateToOutfitCombination(context);
                    },
                  ),
                ),
                FloatyTab(
                  margin: EdgeInsets.zero,
                  selectedColor: const Color(0xFFF3B772),
                  isSelected: tabsRouter.activeIndex == 1,
                  title: 'Warobe',
                  titleStyle: TextStyle(
                    color: tabsRouter.activeIndex == 1
                        ? const Color(0xFFF3B772)
                        : Colors.black,
                    fontFamily: "PlaywriteUSTrad",
                    fontSize: isSmall ? 7.5 : 9, // smaller on narrow screens
                  ),
                  icon: Image.asset(
                    "assets/tabbar/add_icon.png",
                    width: isSmall ? 20 : 22,
                    height: isSmall ? 20 : 22,
                    color: tabsRouter.activeIndex == 1
                        ? Colors.white
                        : Colors.black,
                  ),
                  onTap: () => tabsRouter.setActiveIndex(1),
                  floatyActionButton: FloatyActionButton(
                    icon: Icon(Icons.add),
                    onTap: () {
                      model.navigateToOutfitCombination(context);
                    },
                  ),
                ),
                FloatyTab(
                  margin: EdgeInsets.zero,
                  selectedColor: const Color(0xFFF3B772),
                  isSelected: tabsRouter.activeIndex == 2,
                  title: 'Outfits',
                  titleStyle: TextStyle(
                    color: tabsRouter.activeIndex == 20
                        ? const Color(0xFFF3B772)
                        : Colors.black,
                    fontFamily: "PlaywriteUSTrad",
                    fontSize: isSmall ? 7.5 : 9, // smaller on narrow screens
                  ),
                  icon: Image.asset(
                    "assets/tabbar/wardrobe_icon.png",
                    width: isSmall ? 20 : 22,
                    height: isSmall ? 20 : 22,
                    color: tabsRouter.activeIndex == 2
                        ? Colors.white
                        : Colors.black,
                  ),
                  onTap: () => tabsRouter.setActiveIndex(2),
                  floatyActionButton: FloatyActionButton(
                    icon: Icon(Icons.add),
                    onTap: () {
                      model.navigateToOutfitCombination(context);
                    },
                  ),
                ),
                FloatyTab(
                  margin: EdgeInsets.zero,
                  selectedColor: const Color(0xFFF3B772),
                  isSelected: tabsRouter.activeIndex == 3,
                  title: 'Account',
                  titleStyle: TextStyle(
                    color: tabsRouter.activeIndex == 3
                        ? const Color(0xFFF3B772)
                        : Colors.black,
                    fontFamily: "PlaywriteUSTrad",
                    fontSize: isSmall ? 7.5 : 9, // smaller on narrow screens
                  ),
                  icon: Image.asset(
                    "assets/tabbar/profile_icon.png",
                    width: isSmall ? 20 : 22,
                    height: isSmall ? 20 : 22,
                    color: tabsRouter.activeIndex == 3
                        ? Colors.white
                        : Colors.black,
                  ),
                  onTap: () => tabsRouter.setActiveIndex(3),
                  floatyActionButton: FloatyActionButton(
                    icon: Icon(Icons.add),
                    onTap: () {
                      model.navigateToOutfitCombination(context);
                    },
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
