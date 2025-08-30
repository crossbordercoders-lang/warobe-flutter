import 'package:auto_route/auto_route.dart';
import 'package:floaty_nav_bar/floaty_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/app/kernel/routing/app.router.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/main.viewmodel.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';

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
    return AutoTabsScaffold(
      routes: const [
        HomeRoute(),
        AddItemRoute(),
        WardrobeRoute(),
        ProfileRoute(),
      ],
      bottomNavigationBuilder: (context, tabsRouter) {
        return FloatyNavBar(
          selectedTab: tabsRouter.activeIndex,
          tabs: [
            FloatyTab(
              selectedColor: const Color(0xFFF3B772),
              isSelected: tabsRouter.activeIndex == 0,
              title: 'Home',
              titleStyle: TextStyle(
                color: tabsRouter.activeIndex == 0
                    ? const Color(0xFFF3B772)  // selected
                    : Colors.black,
                // unselected
              ),
              icon: Image.asset(
                "assets/tabbar/home_icon.png",
                color: tabsRouter.activeIndex == 0
                    ? Colors.white
                    : Colors.black,
              ),
              onTap: () => tabsRouter.setActiveIndex(0),
              floatyActionButton: FloatyActionButton(
                icon: Icon(Icons.add),
                onTap: () {
                  NavigationHelper.navigateToCreateOutfit(context);
                },
              ),
            ),
            FloatyTab(
              selectedColor: const Color(0xFFF3B772),
              isSelected: tabsRouter.activeIndex == 1,
              title: 'My Wardrobe',
              titleStyle: TextStyle(
                color: tabsRouter.activeIndex == 1
                    ? const Color(0xFFF3B772)  // selected
                    : Colors.black,            // unselected
              ),
              icon: Image.asset(
                "assets/tabbar/add_icon.png",
                color: tabsRouter.activeIndex == 1
                    ? Colors.white
                    : Colors.black,
              ),
              onTap: () => tabsRouter.setActiveIndex(1),
              floatyActionButton: FloatyActionButton(
                icon: Icon(Icons.add),
                onTap: () {
                  NavigationHelper.navigateToCreateOutfit(context);
                },
              ),
            ),
            FloatyTab(
              selectedColor: const Color(0xFFF3B772),
              isSelected: tabsRouter.activeIndex == 2,
              title: 'My Outfits',
              titleStyle: TextStyle(
                color: tabsRouter.activeIndex == 2
                    ? const Color(0xFFF3B772)  // selected
                    : Colors.black,            // unselected
              ),
              icon: Image.asset(
                "assets/tabbar/wardrobe_icon.png",
                color: tabsRouter.activeIndex == 2
                    ? Colors.white
                    : Colors.black,
              ),
              onTap: () => tabsRouter.setActiveIndex(2),
              floatyActionButton: FloatyActionButton(
                icon: Icon(Icons.add),
                onTap: () {
                  NavigationHelper.navigateToCreateOutfit(context);
                },
              ),
            ),
            FloatyTab(
              selectedColor: const Color(0xFFF3B772),
              isSelected: tabsRouter.activeIndex == 3,
              title: 'Profile',
              titleStyle: TextStyle(
                color: tabsRouter.activeIndex == 3
                    ? const Color(0xFFF3B772)  // selected
                    : Colors.black,            // unselected
              ),
              icon: Image.asset(
                "assets/tabbar/profile_icon.png",
                color: tabsRouter.activeIndex == 3
                    ? Colors.white
                    : Colors.black,
              ),
              onTap: () => tabsRouter.setActiveIndex(3),
              floatyActionButton: FloatyActionButton(
                icon: Icon(Icons.add),
                onTap: () {
                  NavigationHelper.navigateToCreateOutfit(context);
                },
              ),
            ),
          ],
        );
        ;
      },
    );
  }

  Widget _buildTabItem(
    IconData icon,
    String label,
    int index,
    TabsRouter tabsRouter,
  ) {
    final isSelected = tabsRouter.activeIndex == index;
    final primaryColor = Colors.red.shade400;
    final greyColor = Colors.grey.shade400;

    return InkWell(
      onTap: () {
        tabsRouter.setActiveIndex(index);
      },
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: isSelected ? primaryColor : greyColor),
          const SizedBox(height: 4),
          // The label text
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isSelected ? primaryColor : greyColor,
            ),
          ),
        ],
      ),
    );
  }
}
