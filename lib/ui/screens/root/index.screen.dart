import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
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
        AddItemRoute(),
        WardrobeRoute(),
        ProfileRoute(),
      ],
      bottomNavigationBuilder: (context, tabsRouter) {
        return BottomNavigationBar(
          currentIndex: model.currentIndex,
          onTap: (index) {
            model.setIndex(index);
            tabsRouter.setActiveIndex(index);
          },
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.orange.shade300,
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          selectedLabelStyle: TextStyle(
            fontWeight: FontWeight.normal,
            fontFamily: 'PlaywriteUSTrad',
          ),
          items: [
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/images/home.svg',
                colorFilter: const ColorFilter.mode(
                  Colors.grey,
                  BlendMode.srcIn,
                ),
              ),
              activeIcon: SvgPicture.asset(
                'assets/images/home.svg',
                colorFilter: ColorFilter.mode(
                  Colors.orange.shade300,
                  BlendMode.srcIn,
                ),
              ),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/images/add_item.svg',
                colorFilter: const ColorFilter.mode(
                  Colors.grey,
                  BlendMode.srcIn,
                ),
              ),
              activeIcon: SvgPicture.asset(
                'assets/images/add_item.svg',
                colorFilter: ColorFilter.mode(
                  Colors.orange.shade300,
                  BlendMode.srcIn,
                ),
              ),
              label: "Add Items",
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/images/wardrobe.svg',
                colorFilter: const ColorFilter.mode(
                  Colors.grey,
                  BlendMode.srcIn,
                ),
              ),
              activeIcon: SvgPicture.asset(
                'assets/images/wardrobe.svg',
                colorFilter: ColorFilter.mode(
                  Colors.orange.shade300,
                  BlendMode.srcIn,
                ),
              ),
              label: "Wardrobe",
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/images/profile.svg',
                colorFilter: const ColorFilter.mode(
                  Colors.grey,
                  BlendMode.srcIn,
                ),
              ),
              activeIcon: SvgPicture.asset(
                'assets/images/profile.svg',
                colorFilter: ColorFilter.mode(
                  Colors.orange.shade300,
                  BlendMode.srcIn,
                ),
              ),
              label: "Account",
            ),
          ],
        );
      },
    );
  }
}
