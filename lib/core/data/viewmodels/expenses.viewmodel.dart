import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/expenses.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/resources/http/dto/request/exp.dto.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/smart.office.endpoint.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';

///
/// [ExpensesViewModel]
///
class ExpensesViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  ExpensesViewModel({required this.type}) {
    user = authenticationService.user;
  }

  SmartOfficeEndpoint smartOfficeEndpoint = SmartOfficeEndpoint();

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  ///
  User? user;

  final String type;

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<AuthState, ExpensesViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
    required String type,
  }) {
    return ChangeNotifierProxyProvider<AuthState, ExpensesViewModel>(
      create:
          (BuildContext context) =>
              ExpensesViewModel(type: type)..userExpenses(context, type),
      update:
          (_, AuthState state, ExpensesViewModel? previous) =>
              previous!..update(state),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  ///
  /// Provide a built ViewModel
  ///
  static ExpensesViewModel provide(BuildContext context, {bool listen = true}) {
    return Provider.of<ExpensesViewModel>(context, listen: listen);
  }

  ///
  update(AuthState state) {
    user = state.user;
    notifyListeners();
  }

  final GlobalKey<ScaffoldMessengerState> scaffoldKey =
      GlobalKey<ScaffoldMessengerState>();

  Future<void> showSnack(String text, BuildContext context) async {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  List<Expenses> expenses = <Expenses>[];

  Future<void> userExpenses(BuildContext context, String type) async {
    toggleBlocking(block: true, notify: true);
    final empId = await authenticationService.authDAO.getCustomerVehicleId();
    if (empId == null) return;
    final expense = ExpRequestDTO(empId, type);
    try {
      expenses = await smartOfficeEndpoint.userExpenses(
        List.generate(1, (index) => expense),
      );
    } catch (_) {
    } finally {
      toggleBlocking(block: false, notify: true);
    }
  }
}
