// ignore_for_file: unused_element, public_member_api_docs

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';
import 'package:wardrobe_flutter/core/data/models/outfit.dart';
import 'package:wardrobe_flutter/core/data/models/wardrobe.item.dart';
import 'package:wardrobe_flutter/ui/screens/addItem/add.item.screen.dart';
import 'package:wardrobe_flutter/ui/screens/auth/auth.screen.dart';
import 'package:wardrobe_flutter/ui/screens/closets/create/create.closet.screen.dart';
import 'package:wardrobe_flutter/ui/screens/closets/detail/closet.detail.screen.dart';
import 'package:wardrobe_flutter/ui/screens/closets/my.closets.screen.dart';
import 'package:wardrobe_flutter/ui/screens/home/home.screen.dart';
import 'package:wardrobe_flutter/ui/screens/onboarding/onboarding.screen.dart';
import 'package:wardrobe_flutter/ui/screens/otp/otp.screen.dart';
import 'package:wardrobe_flutter/ui/screens/outfit/detail/outfit.detail.screen.dart';
import 'package:wardrobe_flutter/ui/screens/outfit/detail/outfit.result.screen.dart';
import 'package:wardrobe_flutter/ui/screens/outfit/my.outfits.screen.dart';
import 'package:wardrobe_flutter/ui/screens/outfit/outfit_chooser_screen.dart';
import 'package:wardrobe_flutter/ui/screens/profile/edit/edit.profile.screen.dart';
import 'package:wardrobe_flutter/ui/screens/profile/mycredits.screen.dart';
import 'package:wardrobe_flutter/ui/screens/profile/prodile.screen.dart';
import 'package:wardrobe_flutter/ui/screens/root/index.screen.dart';
import 'package:wardrobe_flutter/ui/screens/signup/signup.screen.dart';
import 'package:wardrobe_flutter/ui/screens/splash/landing.screen.dart';
import 'package:wardrobe_flutter/ui/screens/warobe/items.list.screen.dart';
import 'package:wardrobe_flutter/ui/screens/warobe/wardrobe.screen.dart';

part 'app.router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.cupertino();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      // transitionsBuilder: TransitionsBuilders.fadeIn,
      // duration: Duration(microseconds: 300),
      // reverseDuration: Duration(microseconds: 300),
      page: LandingRoute.page,
      path: '/',
      initial: true,
      // guards: [AuthGuard()],
    ),
    AutoRoute(
      // transitionsBuilder: TransitionsBuilders.fadeIn,
      // duration: Duration(microseconds: 300),
      // reverseDuration: Duration(microseconds: 300),
      page: OnBoardingRoute.page,
      path: '/onboard',
    ),
    AutoRoute(
      // transitionsBuilder: TransitionsBuilders.fadeIn,
      // duration: Duration(microseconds: 300),
      // reverseDuration: Duration(microseconds: 300),
      page: AuthRoute.page,
      path: '/login',
    ),
    AutoRoute(
      // transitionsBuilder: TransitionsBuilders.fadeIn,
      // duration: Duration(microseconds: 300),
      // reverseDuration: Duration(microseconds: 300),
      page: SignupRoute.page,
      path: '/signup',
    ),
    AutoRoute(
      // transitionsBuilder: TransitionsBuilders.fadeIn,
      // duration: Duration(microseconds: 300),
      // reverseDuration: Duration(microseconds: 300),
      page: RootRoute.page,
      path: '/main',
      children: [
        AutoRoute(page: HomeRoute.page, path: 'home', initial: true),
        AutoRoute(page: MyClosetsRoute.page, path: 'my-closets'),
        AutoRoute(page: WardrobeRoute.page, path: 'my-wardrobe'),
        AutoRoute(page: ProfileRoute.page, path: 'profile'),
      ],
    ),
    AutoRoute(
      // transitionsBuilder: TransitionsBuilders.fadeIn,
      // duration: Duration(microseconds: 300),
      // reverseDuration: Duration(microseconds: 300),
      page: ProfileRoute.page,
      path: '/profile-screen',
    ),
    AutoRoute(
      // transitionsBuilder: TransitionsBuilders.fadeIn,
      // duration: Duration(microseconds: 300),
      // reverseDuration: Duration(microseconds: 300),
      page: MyCreditsRoute.page,
      path: '/mycredits-screen',
    ),
    AutoRoute(
      // transitionsBuilder: TransitionsBuilders.fadeIn,
      // duration: Duration(microseconds: 300),
      // reverseDuration: Duration(microseconds: 300),
      page: OutfitChooserRoute.page,
      path: '/image-chooser',
    ),
    AutoRoute(
      // transitionsBuilder: TransitionsBuilders.fadeIn,
      // duration: Duration(microseconds: 300),
      // reverseDuration: Duration(microseconds: 300),
      page: OutfitResultRoute.page,
      path: '/outfit-result',
    ),
    AutoRoute(
      // transitionsBuilder: TransitionsBuilders.fadeIn,
      // duration: Duration(microseconds: 300),
      // reverseDuration: Duration(microseconds: 300),
      page: OutfitDetailRoute.page,
      path: '/outfit-detail',
    ),
    AutoRoute(
      // transitionsBuilder: TransitionsBuilders.fadeIn,
      // duration: Duration(microseconds: 300),
      // reverseDuration: Duration(microseconds: 300),
      page: AddWardrobeItemRoute.page,
      path: '/add-wardrobe-item',
    ),
    AutoRoute(
      // transitionsBuilder: TransitionsBuilders.fadeIn,
      // duration: Duration(microseconds: 300),
      // reverseDuration: Duration(microseconds: 300),
      page: OTPRoute.page,
      path: '/otp-screen',
    ),
    AutoRoute(
      // transitionsBuilder: TransitionsBuilders.fadeIn,
      // duration: Duration(microseconds: 300),
      // reverseDuration: Duration(microseconds: 300),
      page: ClosetDetailRoute.page,
      path: '/closet-detail-screen',
    ),
    AutoRoute(
      // transitionsBuilder: TransitionsBuilders.fadeIn,
      // duration: Duration(microseconds: 300),
      // reverseDuration: Duration(microseconds: 300),
      page: MyOutfitRoute.page,
      path: '/my-outfits',
    ),
    AutoRoute(
      // transitionsBuilder: TransitionsBuilders.fadeIn,
      // duration: Duration(microseconds: 300),
      // reverseDuration: Duration(microseconds: 300),
      page: CreateClosetRoute.page,
      path: '/create-closet',
    ),
    AutoRoute(
      // transitionsBuilder: TransitionsBuilders.fadeIn,
      // duration: Duration(microseconds: 300),
      // reverseDuration: Duration(microseconds: 300),
      page: MyItemsRoute.page,
      path: '/my-items',
    ),
    AutoRoute(
      // transitionsBuilder: TransitionsBuilders.fadeIn,
      // duration: Duration(microseconds: 300),
      // reverseDuration: Duration(microseconds: 300),
      page: EditProfileRoute.page,
      path: '/edit-profile',
    ),
  ];
}
