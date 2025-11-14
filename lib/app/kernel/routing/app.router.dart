// ignore_for_file: unused_element, public_member_api_docs

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';
import 'package:wardrobe_flutter/core/data/models/outfit.dart';
import 'package:wardrobe_flutter/core/data/models/wardrobe.item.dart';
import 'package:wardrobe_flutter/ui/screens/addItem/add.item.screen.dart';
import 'package:wardrobe_flutter/ui/screens/auth/auth.screen.dart';
import 'package:wardrobe_flutter/ui/screens/auth/forgot/forgot.password.screen.dart';
import 'package:wardrobe_flutter/ui/screens/closets/create/create.closet.screen.dart';
import 'package:wardrobe_flutter/ui/screens/closets/detail/closet.detail.screen.dart';
import 'package:wardrobe_flutter/ui/screens/closets/my.closets.screen.dart';
import 'package:wardrobe_flutter/ui/screens/home/home.screen.dart';
import 'package:wardrobe_flutter/ui/screens/onboarding/onboarding.screen.dart';
import 'package:wardrobe_flutter/ui/screens/otp/otp.screen.dart';
import 'package:wardrobe_flutter/ui/screens/outfit/detail/outfit.detail.screen.dart';
import 'package:wardrobe_flutter/ui/screens/outfit/detail/outfit.result.screen.dart';
import 'package:wardrobe_flutter/ui/screens/outfit/my.outfits.screen.dart';
import 'package:wardrobe_flutter/ui/screens/outfit/outfit.new.screen.dart';
import 'package:wardrobe_flutter/ui/screens/outfit/outfit.slider.screen.dart';
import 'package:wardrobe_flutter/ui/screens/outfit/outfit_chooser_screen.dart';
import 'package:wardrobe_flutter/ui/screens/profile/contact/contact.us.screen.dart';
import 'package:wardrobe_flutter/ui/screens/profile/edit/edit.profile.screen.dart';
import 'package:wardrobe_flutter/ui/screens/profile/mycredits.screen.dart';
import 'package:wardrobe_flutter/ui/screens/profile/prodile.screen.dart';
import 'package:wardrobe_flutter/ui/screens/purchase/purchase.screen.dart';
import 'package:wardrobe_flutter/ui/screens/root/index.screen.dart';
import 'package:wardrobe_flutter/ui/screens/signup/signup.screen.dart';
import 'package:wardrobe_flutter/ui/screens/splash/landing.screen.dart';
import 'package:wardrobe_flutter/ui/screens/warobe/items.list.screen.dart';
import 'package:wardrobe_flutter/ui/screens/warobe/wardrobe.screen.dart';
import 'package:wardrobe_flutter/ui/screens/web/webview.screen.dart';

part 'app.router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.cupertino();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      page: LandingRoute.page,
      path: '/',
      initial: true,
      // guards: [AuthGuard()],
    ),
    AutoRoute(page: OnBoardingRoute.page, path: '/onboard'),
    AutoRoute(page: AuthRoute.page, path: '/login'),
    AutoRoute(page: SignupRoute.page, path: '/signup'),
    AutoRoute(
      page: RootRoute.page,
      path: '/main',
      children: [
        AutoRoute(page: HomeRoute.page, path: 'home', initial: true),
        AutoRoute(page: WardrobeRoute.page, path: 'my-wardrobe'),
        AutoRoute(page: MyClosetsRoute.page, path: 'my-closets'),
        AutoRoute(page: ProfileRoute.page, path: 'profile'),
      ],
    ),
    AutoRoute(page: MyCreditsRoute.page, path: '/mycredits-screen'),
    AutoRoute(page: OutfitChooserRoute.page, path: '/image-chooser'),
    AutoRoute(page: OutfitSliderRoute.page, path: '/outfit-gen-slider'),
    AutoRoute(page: OutfitResultRoute.page, path: '/outfit-result'),
    AutoRoute(page: OutfitDetailRoute.page, path: '/outfit-detail'),
    AutoRoute(page: AddWardrobeItemRoute.page, path: '/add-wardrobe-item'),
    AutoRoute(page: OTPRoute.page, path: '/otp-screen'),
    AutoRoute(page: ClosetDetailRoute.page, path: '/closet-detail-screen'),
    AutoRoute(page: MyOutfitRoute.page, path: '/my-outfits'),
    AutoRoute(page: CreateClosetRoute.page, path: '/create-closet'),
    AutoRoute(page: MyItemsRoute.page, path: '/my-items'),
    AutoRoute(page: EditProfileRoute.page, path: '/edit-profile'),
    AutoRoute(page: PurchaseRoute.page, path: '/purchase'),
    AutoRoute(
      page: WebViewRoute.page,
      path: '/webview',
      fullscreenDialog: true,
    ),
    AutoRoute(page: ContactUsRoute.page, path: '/contact-us'),
    AutoRoute(page: ForgotPasswordRoute.page, path: '/forgot-password'),
    AutoRoute(page: OutfitNewRoute.page, path: '/outfit-new'),
  ];
}
