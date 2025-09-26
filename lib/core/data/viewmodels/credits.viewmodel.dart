import 'package:dio/dio.dart';
import 'package:event_bus_plus/res/app_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/history.dart';
import 'package:wardrobe_flutter/core/data/models/packs.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/user.endpoint.dart';
import 'package:wardrobe_flutter/core/data/resources/http/models/error.response.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/events/purchase.event.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';
import 'package:wardrobe_flutter/core/services/ui/dialog.service.dart';
import 'package:wardrobe_flutter/main.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/loader.dart';

///
/// [CreditsViewModel]
///
class CreditsViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  CreditsViewModel() {
    user = authenticationService.user;
  }

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  final UserEndpoint _userEndpoint = UserEndpoint();

  ///
  User? user;

  List<Pack> packs = <Pack>[];
  Map<String, List<History>> histories = {};

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<AuthState, CreditsViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
  }) {
    return ChangeNotifierProxyProvider<AuthState, CreditsViewModel>(
      create: (BuildContext context) => CreditsViewModel()
        ..initEventBus(context)
        ..getUser(context)
        ..getPacks(context)
        ..getHistory(context),
      update: (_, AuthState state, CreditsViewModel? previous) =>
          previous!..update(state),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  ///
  /// Provide a built ViewModel
  ///
  static CreditsViewModel provide(BuildContext context, {bool listen = true}) {
    return Provider.of<CreditsViewModel>(context, listen: listen);
  }

  ///
  void update(AuthState state) async {
    user = state.user;
    notifyListeners();
  }

  void navigateToWebView(BuildContext context, String? purchaseUrl) {
    NavigationHelper.navigateToWebViewPurchase(context, purchaseUrl);
  }

  void getUser(BuildContext context) async {
    toggleBlocking(block: true, notify: true);
    try {
      final response = await _userEndpoint.me();
      user = response.data(User.fromJson);
    } on DioException catch (e) {
      if (context.mounted && e is ErrorResponse) {
        DialogService.of(
          context,
        ).showError(e.handleErrorResponse() ?? e.message.toString());
      }
    } finally {
      toggleBlocking(block: false, notify: true);
    }
  }

  void getPacks(BuildContext context) async {
    toggleBlocking(block: true, notify: true);
    try {
      final response = await _userEndpoint.packs();
      packs = response.manyData(Pack.fromJson) ?? [];
    } on DioException catch (e) {
      if (context.mounted && e is ErrorResponse) {
        DialogService.of(
          context,
        ).showError(e.handleErrorResponse() ?? e.message.toString());
      }
    } finally {
      toggleBlocking(block: false, notify: true);
    }
  }

  Future<void> getHistory(BuildContext context) async {
    toggleBlocking(block: true, notify: true);
    try {
      final response = await _userEndpoint.histories();
      final data = response.manyData(History.fromJson) ?? [];
      histories = groupHistoriesByDate(data);
    } on DioException catch (e) {
      if (context.mounted && e is ErrorResponse) {
        DialogService.of(
          context,
        ).showError(e.handleErrorResponse() ?? e.message.toString());
      }
    } finally {
      toggleBlocking(block: false, notify: true);
    }
  }

  Map<String, List<History>> groupHistoriesByDate(List<History> histories) {
    final Map<String, List<History>> grouped = {};

    for (var history in histories) {
      if (!grouped.containsKey(history.date)) {
        grouped[history.date] = [];
      }
      grouped[history.date]!.add(history);
    }

    return grouped;
  }

  String formatCurrency(
    double amount,
    String currencyCode,
    BuildContext context,
  ) {
    final format = NumberFormat.simpleCurrency(
      name: currencyCode.toUpperCase(),
      locale: Localizations.localeOf(context).toString(),
    );
    return format.format(amount);
  }

  void purchase(BuildContext context, Pack pack) async {
    try {
      EasyLoading.show(status: 'Fetch payment link', indicator: Loader());
      final response = await _userEndpoint.purchase(pack.id);

      if (response.purchaseUrl != null && context.mounted) {
        navigateToWebView(context, response.purchaseUrl);
      }
    } on DioException catch (e) {
      if (context.mounted && e is ErrorResponse) {
        DialogService.of(
          context,
        ).showError(e.handleErrorResponse() ?? e.message.toString());
      }
    } finally {
      EasyLoading.dismiss();
    }
  }

  String formatTransactionDate(String dateValue) {
    final DateTime date = DateTime.parse(dateValue); // "2025-09-17"
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final txDate = DateTime(date.year, date.month, date.day);

    if (txDate == today) {
      return "Today, ${DateFormat('MMM d, yyyy').format(date)}";
    } else if (txDate == yesterday) {
      return "Yesterday, ${DateFormat('MMM d, yyyy').format(date)}";
    } else {
      return DateFormat('MMM d, yyyy').format(date);
    }
  }

  String formatTime(String dateValue) {
    final DateTime dt = DateTime.parse(dateValue); // "2025-09-12 07:44:35"
    return DateFormat('hh:mm a').format(dt); // -> "07:44 AM" or "03:20 PM"
  }

  void initEventBus(BuildContext context) {
    wardrobeEventBus.on<AppEvent>().listen((event) async {
      if (event is PurchaseEvent) {
        if (event.refresh) {
          wardrobeEventBus.complete(PurchaseEvent());
          await authenticationService.reload();
          if (context.mounted) await getHistory(context);
        }
      }
    });
  }
}
