// ignore_for_file: unused_element, public_member_api_docs

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';
import 'package:wardrobe_flutter/core/data/models/outfit.dart';
import 'package:wardrobe_flutter/core/data/models/wardrobe.item.dart';
import 'package:wardrobe_flutter/ui/screens/addItem/add.item.screen.dart';
import 'package:wardrobe_flutter/ui/screens/addItem/detail/item.detail.screen.dart';
import 'package:wardrobe_flutter/ui/screens/auth/auth.screen.dart';
import 'package:wardrobe_flutter/ui/screens/auth/setup.screen.dart';
import 'package:wardrobe_flutter/ui/screens/closets/create/create.closet.screen.dart';
import 'package:wardrobe_flutter/ui/screens/closets/detail/closet.detail.screen.dart';
import 'package:wardrobe_flutter/ui/screens/closets/my.closets.screen.dart';
import 'package:wardrobe_flutter/ui/screens/home/home.screen.dart';
import 'package:wardrobe_flutter/ui/screens/image.combination.dart';
import 'package:wardrobe_flutter/ui/screens/onboarding/onboarding.screen.dart';
import 'package:wardrobe_flutter/ui/screens/otp/otp.screen.dart';
import 'package:wardrobe_flutter/ui/screens/outfit/detail/outfit.detail.screen.dart';
import 'package:wardrobe_flutter/ui/screens/outfit/detail/outfit.result.screen.dart';
import 'package:wardrobe_flutter/ui/screens/outfit/my.outfits.screen.dart';
import 'package:wardrobe_flutter/ui/screens/outfit/outfit_chooser_screen.dart';
import 'package:wardrobe_flutter/ui/screens/profile/mycredits.screen.dart';
import 'package:wardrobe_flutter/ui/screens/profile/prodile.screen.dart';
import 'package:wardrobe_flutter/ui/screens/root/add.expense.screen.dart';
import 'package:wardrobe_flutter/ui/screens/root/exp.list.screen.dart';
import 'package:wardrobe_flutter/ui/screens/root/index.screen.dart';
import 'package:wardrobe_flutter/ui/screens/signup/signup.screen.dart';
import 'package:wardrobe_flutter/ui/screens/splash/landing.screen.dart';
import 'package:wardrobe_flutter/ui/screens/warobe/items.list.screen.dart';
import 'package:wardrobe_flutter/ui/screens/warobe/wardrobe.screen.dart';

part 'app.router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AdaptiveRoute> get routes => [
    AdaptiveRoute(page: AuthRoute.page, path: '/login'),
    AdaptiveRoute(page: SignupRoute.page, path: '/signup'),
    AdaptiveRoute(
      page: LandingRoute.page,
      path: '/',
      initial: true,
      // guards: [AuthGuard()],
    ),
    AdaptiveRoute(page: OnBoardingRoute.page, path: '/onboard'),
    AdaptiveRoute(
      page: RootRoute.page,
      path: '/main',
      children: [
        AutoRoute(page: HomeRoute.page, path: 'home', initial: true),
        AutoRoute(page: MyClosetsRoute.page, path: 'my-closets'),
        AutoRoute(page: WardrobeRoute.page, path: 'my-wardrobe'),
        AutoRoute(page: ProfileRoute.page, path: 'profile'),
      ],
    ),
    AdaptiveRoute(page: SetupRoute.page, path: '/setup-screen'),
    AdaptiveRoute(page: AddExpenseRoute.page, path: '/add-expense-screen'),
    AdaptiveRoute(page: ProfileRoute.page, path: '/profile-screen'),
    AdaptiveRoute(page: ExpListRoute.page, path: '/exp-list-screen'),
    AdaptiveRoute(page: MyCreditsRoute.page, path: '/mycredits-screen'),
    AdaptiveRoute(page: ImageCombinationRoute.page, path: '/image-combination'),
    AdaptiveRoute(page: OutfitChooserRoute.page, path: '/image-chooser'),
    AdaptiveRoute(page: OutfitResultRoute.page, path: '/outfit-result'),
    AdaptiveRoute(page: OutfitDetailRoute.page, path: '/outfit-detail'),
    AdaptiveRoute(page: AddWardrobeItemRoute.page, path: '/add-wardrobe-item'),
    AdaptiveRoute(page: OTPRoute.page, path: '/otp-screen'),
    AdaptiveRoute(page: ClosetDetailRoute.page, path: '/closet-detail-screen'),
    AdaptiveRoute(page: MyOutfitRoute.page, path: '/my-outfits'),
    AdaptiveRoute(page: ItemDetailRoute.page, path: '/item-detail'),
    AdaptiveRoute(page: CreateClosetRoute.page, path: '/create-closet'),
    AdaptiveRoute(page: MyItemsRoute.page, path: '/my-items'),
  ];
}
