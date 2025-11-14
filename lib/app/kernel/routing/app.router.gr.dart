// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app.router.dart';

/// generated route for
/// [AddWardrobeItemScreen]
class AddWardrobeItemRoute extends PageRouteInfo<AddWardrobeItemRouteArgs> {
  AddWardrobeItemRoute({
    Key? key,
    Wardrobe? wardrobe,
    List<PageRouteInfo>? children,
  }) : super(
         AddWardrobeItemRoute.name,
         args: AddWardrobeItemRouteArgs(key: key, wardrobe: wardrobe),
         initialChildren: children,
       );

  static const String name = 'AddWardrobeItemRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AddWardrobeItemRouteArgs>(
        orElse: () => const AddWardrobeItemRouteArgs(),
      );
      return AddWardrobeItemScreen(key: args.key, wardrobe: args.wardrobe);
    },
  );
}

class AddWardrobeItemRouteArgs {
  const AddWardrobeItemRouteArgs({this.key, this.wardrobe});

  final Key? key;

  final Wardrobe? wardrobe;

  @override
  String toString() {
    return 'AddWardrobeItemRouteArgs{key: $key, wardrobe: $wardrobe}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AddWardrobeItemRouteArgs) return false;
    return key == other.key && wardrobe == other.wardrobe;
  }

  @override
  int get hashCode => key.hashCode ^ wardrobe.hashCode;
}

/// generated route for
/// [AuthScreen]
class AuthRoute extends PageRouteInfo<void> {
  const AuthRoute({List<PageRouteInfo>? children})
    : super(AuthRoute.name, initialChildren: children);

  static const String name = 'AuthRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AuthScreen();
    },
  );
}

/// generated route for
/// [ClosetDetailScreen]
class ClosetDetailRoute extends PageRouteInfo<ClosetDetailRouteArgs> {
  ClosetDetailRoute({
    Key? key,
    required Closet closet,
    List<PageRouteInfo>? children,
  }) : super(
         ClosetDetailRoute.name,
         args: ClosetDetailRouteArgs(key: key, closet: closet),
         initialChildren: children,
       );

  static const String name = 'ClosetDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ClosetDetailRouteArgs>();
      return ClosetDetailScreen(key: args.key, closet: args.closet);
    },
  );
}

class ClosetDetailRouteArgs {
  const ClosetDetailRouteArgs({this.key, required this.closet});

  final Key? key;

  final Closet closet;

  @override
  String toString() {
    return 'ClosetDetailRouteArgs{key: $key, closet: $closet}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ClosetDetailRouteArgs) return false;
    return key == other.key && closet == other.closet;
  }

  @override
  int get hashCode => key.hashCode ^ closet.hashCode;
}

/// generated route for
/// [ContactUsScreen]
class ContactUsRoute extends PageRouteInfo<void> {
  const ContactUsRoute({List<PageRouteInfo>? children})
    : super(ContactUsRoute.name, initialChildren: children);

  static const String name = 'ContactUsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ContactUsScreen();
    },
  );
}

/// generated route for
/// [CreateClosetScreen]
class CreateClosetRoute extends PageRouteInfo<CreateClosetRouteArgs> {
  CreateClosetRoute({Key? key, Closet? closet, List<PageRouteInfo>? children})
    : super(
        CreateClosetRoute.name,
        args: CreateClosetRouteArgs(key: key, closet: closet),
        initialChildren: children,
      );

  static const String name = 'CreateClosetRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CreateClosetRouteArgs>(
        orElse: () => const CreateClosetRouteArgs(),
      );
      return CreateClosetScreen(key: args.key, closet: args.closet);
    },
  );
}

class CreateClosetRouteArgs {
  const CreateClosetRouteArgs({this.key, this.closet});

  final Key? key;

  final Closet? closet;

  @override
  String toString() {
    return 'CreateClosetRouteArgs{key: $key, closet: $closet}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CreateClosetRouteArgs) return false;
    return key == other.key && closet == other.closet;
  }

  @override
  int get hashCode => key.hashCode ^ closet.hashCode;
}

/// generated route for
/// [EditProfileScreen]
class EditProfileRoute extends PageRouteInfo<void> {
  const EditProfileRoute({List<PageRouteInfo>? children})
    : super(EditProfileRoute.name, initialChildren: children);

  static const String name = 'EditProfileRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const EditProfileScreen();
    },
  );
}

/// generated route for
/// [ForgotPasswordScreen]
class ForgotPasswordRoute extends PageRouteInfo<void> {
  const ForgotPasswordRoute({List<PageRouteInfo>? children})
    : super(ForgotPasswordRoute.name, initialChildren: children);

  static const String name = 'ForgotPasswordRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ForgotPasswordScreen();
    },
  );
}

/// generated route for
/// [HomeScreen]
class HomeRoute extends PageRouteInfo<void> {
  const HomeRoute({List<PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HomeScreen();
    },
  );
}

/// generated route for
/// [LandingScreen]
class LandingRoute extends PageRouteInfo<void> {
  const LandingRoute({List<PageRouteInfo>? children})
    : super(LandingRoute.name, initialChildren: children);

  static const String name = 'LandingRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LandingScreen();
    },
  );
}

/// generated route for
/// [MyClosetsScreen]
class MyClosetsRoute extends PageRouteInfo<void> {
  const MyClosetsRoute({List<PageRouteInfo>? children})
    : super(MyClosetsRoute.name, initialChildren: children);

  static const String name = 'MyClosetsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MyClosetsScreen();
    },
  );
}

/// generated route for
/// [MyCreditsScreen]
class MyCreditsRoute extends PageRouteInfo<void> {
  const MyCreditsRoute({List<PageRouteInfo>? children})
    : super(MyCreditsRoute.name, initialChildren: children);

  static const String name = 'MyCreditsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MyCreditsScreen();
    },
  );
}

/// generated route for
/// [MyItemsScreen]
class MyItemsRoute extends PageRouteInfo<MyItemsRouteArgs> {
  MyItemsRoute({Key? key, Closet? closet, List<PageRouteInfo>? children})
    : super(
        MyItemsRoute.name,
        args: MyItemsRouteArgs(key: key, closet: closet),
        initialChildren: children,
      );

  static const String name = 'MyItemsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MyItemsRouteArgs>(
        orElse: () => const MyItemsRouteArgs(),
      );
      return MyItemsScreen(key: args.key, closet: args.closet);
    },
  );
}

class MyItemsRouteArgs {
  const MyItemsRouteArgs({this.key, this.closet});

  final Key? key;

  final Closet? closet;

  @override
  String toString() {
    return 'MyItemsRouteArgs{key: $key, closet: $closet}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! MyItemsRouteArgs) return false;
    return key == other.key && closet == other.closet;
  }

  @override
  int get hashCode => key.hashCode ^ closet.hashCode;
}

/// generated route for
/// [MyOutfitScreen]
class MyOutfitRoute extends PageRouteInfo<MyOutfitRouteArgs> {
  MyOutfitRoute({
    Key? key,
    Closet? closet,
    bool isBottomSheet = false,
    List<PageRouteInfo>? children,
  }) : super(
         MyOutfitRoute.name,
         args: MyOutfitRouteArgs(
           key: key,
           closet: closet,
           isBottomSheet: isBottomSheet,
         ),
         initialChildren: children,
       );

  static const String name = 'MyOutfitRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MyOutfitRouteArgs>(
        orElse: () => const MyOutfitRouteArgs(),
      );
      return MyOutfitScreen(
        key: args.key,
        closet: args.closet,
        isBottomSheet: args.isBottomSheet,
      );
    },
  );
}

class MyOutfitRouteArgs {
  const MyOutfitRouteArgs({this.key, this.closet, this.isBottomSheet = false});

  final Key? key;

  final Closet? closet;

  final bool isBottomSheet;

  @override
  String toString() {
    return 'MyOutfitRouteArgs{key: $key, closet: $closet, isBottomSheet: $isBottomSheet}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! MyOutfitRouteArgs) return false;
    return key == other.key &&
        closet == other.closet &&
        isBottomSheet == other.isBottomSheet;
  }

  @override
  int get hashCode => key.hashCode ^ closet.hashCode ^ isBottomSheet.hashCode;
}

/// generated route for
/// [OTPScreen]
class OTPRoute extends PageRouteInfo<OTPRouteArgs> {
  OTPRoute({Key? key, required bool isRegister, List<PageRouteInfo>? children})
    : super(
        OTPRoute.name,
        args: OTPRouteArgs(key: key, isRegister: isRegister),
        initialChildren: children,
      );

  static const String name = 'OTPRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OTPRouteArgs>();
      return OTPScreen(key: args.key, isRegister: args.isRegister);
    },
  );
}

class OTPRouteArgs {
  const OTPRouteArgs({this.key, required this.isRegister});

  final Key? key;

  final bool isRegister;

  @override
  String toString() {
    return 'OTPRouteArgs{key: $key, isRegister: $isRegister}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OTPRouteArgs) return false;
    return key == other.key && isRegister == other.isRegister;
  }

  @override
  int get hashCode => key.hashCode ^ isRegister.hashCode;
}

/// generated route for
/// [OnBoardingScreen]
class OnBoardingRoute extends PageRouteInfo<void> {
  const OnBoardingRoute({List<PageRouteInfo>? children})
    : super(OnBoardingRoute.name, initialChildren: children);

  static const String name = 'OnBoardingRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const OnBoardingScreen();
    },
  );
}

/// generated route for
/// [OutfitChooserScreen]
class OutfitChooserRoute extends PageRouteInfo<void> {
  const OutfitChooserRoute({List<PageRouteInfo>? children})
    : super(OutfitChooserRoute.name, initialChildren: children);

  static const String name = 'OutfitChooserRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const OutfitChooserScreen();
    },
  );
}

/// generated route for
/// [OutfitDetailScreen]
class OutfitDetailRoute extends PageRouteInfo<OutfitDetailRouteArgs> {
  OutfitDetailRoute({
    Key? key,
    required Outfit outfit,
    List<PageRouteInfo>? children,
  }) : super(
         OutfitDetailRoute.name,
         args: OutfitDetailRouteArgs(key: key, outfit: outfit),
         initialChildren: children,
       );

  static const String name = 'OutfitDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OutfitDetailRouteArgs>();
      return OutfitDetailScreen(key: args.key, outfit: args.outfit);
    },
  );
}

class OutfitDetailRouteArgs {
  const OutfitDetailRouteArgs({this.key, required this.outfit});

  final Key? key;

  final Outfit outfit;

  @override
  String toString() {
    return 'OutfitDetailRouteArgs{key: $key, outfit: $outfit}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OutfitDetailRouteArgs) return false;
    return key == other.key && outfit == other.outfit;
  }

  @override
  int get hashCode => key.hashCode ^ outfit.hashCode;
}

/// generated route for
/// [OutfitNewScreen]
class OutfitNewRoute extends PageRouteInfo<void> {
  const OutfitNewRoute({List<PageRouteInfo>? children})
    : super(OutfitNewRoute.name, initialChildren: children);

  static const String name = 'OutfitNewRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const OutfitNewScreen();
    },
  );
}

/// generated route for
/// [OutfitResultScreen]
class OutfitResultRoute extends PageRouteInfo<OutfitResultRouteArgs> {
  OutfitResultRoute({
    Key? key,
    required Outfit? data,
    List<PageRouteInfo>? children,
  }) : super(
         OutfitResultRoute.name,
         args: OutfitResultRouteArgs(key: key, data: data),
         initialChildren: children,
       );

  static const String name = 'OutfitResultRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OutfitResultRouteArgs>();
      return OutfitResultScreen(key: args.key, data: args.data);
    },
  );
}

class OutfitResultRouteArgs {
  const OutfitResultRouteArgs({this.key, required this.data});

  final Key? key;

  final Outfit? data;

  @override
  String toString() {
    return 'OutfitResultRouteArgs{key: $key, data: $data}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OutfitResultRouteArgs) return false;
    return key == other.key && data == other.data;
  }

  @override
  int get hashCode => key.hashCode ^ data.hashCode;
}

/// generated route for
/// [OutfitSliderScreen]
class OutfitSliderRoute extends PageRouteInfo<void> {
  const OutfitSliderRoute({List<PageRouteInfo>? children})
    : super(OutfitSliderRoute.name, initialChildren: children);

  static const String name = 'OutfitSliderRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const OutfitSliderScreen();
    },
  );
}

/// generated route for
/// [ProfileScreen]
class ProfileRoute extends PageRouteInfo<void> {
  const ProfileRoute({List<PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfileScreen();
    },
  );
}

/// generated route for
/// [PurchaseScreen]
class PurchaseRoute extends PageRouteInfo<PurchaseRouteArgs> {
  PurchaseRoute({
    Key? key,
    required String purchaseUrl,
    List<PageRouteInfo>? children,
  }) : super(
         PurchaseRoute.name,
         args: PurchaseRouteArgs(key: key, purchaseUrl: purchaseUrl),
         initialChildren: children,
       );

  static const String name = 'PurchaseRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PurchaseRouteArgs>();
      return PurchaseScreen(key: args.key, purchaseUrl: args.purchaseUrl);
    },
  );
}

class PurchaseRouteArgs {
  const PurchaseRouteArgs({this.key, required this.purchaseUrl});

  final Key? key;

  final String purchaseUrl;

  @override
  String toString() {
    return 'PurchaseRouteArgs{key: $key, purchaseUrl: $purchaseUrl}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PurchaseRouteArgs) return false;
    return key == other.key && purchaseUrl == other.purchaseUrl;
  }

  @override
  int get hashCode => key.hashCode ^ purchaseUrl.hashCode;
}

/// generated route for
/// [RootScreen]
class RootRoute extends PageRouteInfo<void> {
  const RootRoute({List<PageRouteInfo>? children})
    : super(RootRoute.name, initialChildren: children);

  static const String name = 'RootRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const RootScreen();
    },
  );
}

/// generated route for
/// [SignupScreen]
class SignupRoute extends PageRouteInfo<void> {
  const SignupRoute({List<PageRouteInfo>? children})
    : super(SignupRoute.name, initialChildren: children);

  static const String name = 'SignupRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SignupScreen();
    },
  );
}

/// generated route for
/// [WardrobeScreen]
class WardrobeRoute extends PageRouteInfo<void> {
  const WardrobeRoute({List<PageRouteInfo>? children})
    : super(WardrobeRoute.name, initialChildren: children);

  static const String name = 'WardrobeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const WardrobeScreen();
    },
  );
}

/// generated route for
/// [WebViewScreen]
class WebViewRoute extends PageRouteInfo<WebViewRouteArgs> {
  WebViewRoute({Key? key, required String url, List<PageRouteInfo>? children})
    : super(
        WebViewRoute.name,
        args: WebViewRouteArgs(key: key, url: url),
        initialChildren: children,
      );

  static const String name = 'WebViewRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WebViewRouteArgs>();
      return WebViewScreen(key: args.key, url: args.url);
    },
  );
}

class WebViewRouteArgs {
  const WebViewRouteArgs({this.key, required this.url});

  final Key? key;

  final String url;

  @override
  String toString() {
    return 'WebViewRouteArgs{key: $key, url: $url}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! WebViewRouteArgs) return false;
    return key == other.key && url == other.url;
  }

  @override
  int get hashCode => key.hashCode ^ url.hashCode;
}
