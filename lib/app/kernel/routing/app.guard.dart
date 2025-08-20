// import 'package:app/app/kernel/routing/app.router.dart';
// import 'package:app/core/services/injected/authentication.service.dart';
import 'package:auto_route/auto_route.dart';
import 'package:wardrobe_flutter/app/kernel/routing/app.router.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';

///
/// [AuthGuard]
///
class AuthGuard extends AutoRouteGuard {
  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    if (!AuthenticationService.injected().authenticated) {
      router.pushAndPopUntil(AuthRoute(), predicate: (_) => false);
    } else {
      resolver.next();
    }
  }
}
