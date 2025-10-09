import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:wardrobe_flutter/app/kernel/routing/app.router.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';
import 'package:wardrobe_flutter/core/data/models/outfit.dart';
import 'package:wardrobe_flutter/core/data/models/wardrobe.item.dart';

///
/// [NavigationHelper]
///
class NavigationHelper {
  ///
  /// Navigate to home
  ///
  static void navigateToHome(BuildContext context) {
    context.router.root.pushAndPopUntil(
      const RootRoute(),
      predicate: (_) => false,
    );
  }

  ///
  /// Navigate to home
  ///
  static void navigateToOTO(BuildContext context, bool isRegister) {
    context.router.root.push(OTPRoute(isRegister: isRegister));
  }

  ///
  /// Navigate to home
  ///
  static void navigateToOTOOnly(BuildContext context, bool isRegister) {
    context.router.root.pushAndPopUntil(
      OTPRoute(isRegister: isRegister),
      predicate: (_) => false,
    );
  }

  ///
  /// Navigate to Login
  ///
  static void navigateToLogin(BuildContext context) {
    context.router.root.pushAndPopUntil(AuthRoute(), predicate: (_) => false);
  }

  static void navigateToOnBoarding(BuildContext context) {
    context.router.root.pushAndPopUntil(
      OnBoardingRoute(),
      predicate: (_) => false,
    );
  }

  static void navigateToSignUp(BuildContext context) {
    context.router.root.push(SignupRoute());
  }

  static void navigateToHomeScreen(BuildContext context) {
    context.router.root.pushAndPopUntil(RootRoute(), predicate: (_) => false);
  }

  static Future<dynamic> navigateToAddItemScreen(
    BuildContext context,
    Wardrobe? wardrobe,
  ) async {
    return await context.router.root.push(
      AddWardrobeItemRoute(wardrobe: wardrobe),
    );
  }

  static void navigateToCreateOutfit(BuildContext context) {
    context.router.root.push(OutfitChooserRoute());
  }

  static void navigateToOutfitDetail(BuildContext context, Outfit outfit) {
    context.router.root.push(OutfitDetailRoute(outfit: outfit));
  }

  static void navigateToOutfitDetailPopAndPush(
    BuildContext context,
    Outfit outfit,
  ) {
    context.router.root.popAndPush(OutfitDetailRoute(outfit: outfit));
  }

  static void navigateToOutfitPopAndPush(BuildContext context, Outfit outfit) {
    context.router.root.popAndPush(OutfitResultRoute(data: outfit));
  }

  static void navigateToClosetDetail(BuildContext context, Closet closet) {
    context.router.root.push(ClosetDetailRoute(closet: closet));
  }

  static void navigateToClosetDetailPopAndPush(
    BuildContext context,
    Closet closet,
  ) {
    context.router.root.popAndPush(ClosetDetailRoute(closet: closet));
  }

  static void navigateFromNotification() {}

  static void navigateToMyOutfits(BuildContext context, {Closet? closet}) {
    context.router.root.push(MyOutfitRoute(closet: closet));
  }

  static void navigateToMyItems(BuildContext context, {Closet? closet}) {
    context.router.root.push(MyItemsRoute(closet: closet));
  }

  static void navigateToCreateCloset(BuildContext context, Closet? closet) {
    context.router.root.push(CreateClosetRoute(closet: closet));
  }

  static void navigateToEditProfile(BuildContext context) {
    context.router.root.push(EditProfileRoute());
  }

  static void navigateToMyCredits(BuildContext context) {
    context.router.root.push(MyCreditsRoute());
  }

  static void navigateToWebViewPurchase(
    BuildContext context,
    String? purchaseUrl,
  ) {
    context.router.root.push(
      PurchaseRoute(purchaseUrl: purchaseUrl.toString()),
    );
  }

  static void navigateToWebView(BuildContext context, String? url) {
    context.router.root.push(WebViewRoute(url: url.toString()));
  }

  static void navigateToContactUs(BuildContext context) {
    context.router.root.push(ContactUsRoute());
  }

  static void navigateToForgotPassword(BuildContext context) {
    context.router.root.push(ForgotPasswordRoute());
  }

  static void navigateChooser(BuildContext context) {
    context.router.root.popAndPush(OutfitChooserRoute());
  }

  static void navigateSlider(BuildContext context) {
    context.router.root.popAndPush(OutfitSliderRoute());
  }
}
