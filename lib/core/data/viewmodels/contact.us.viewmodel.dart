import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';

///
/// [ContactUsViewModel]
///
class ContactUsViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  ContactUsViewModel() {
    user = authenticationService.user;
  }

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  ///
  User? user;

  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final subjectController = TextEditingController();
  final messageController = TextEditingController();

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<AuthState, ContactUsViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
  }) {
    return ChangeNotifierProxyProvider<AuthState, ContactUsViewModel>(
      create: (BuildContext context) => ContactUsViewModel(),
      update: (_, AuthState state, ContactUsViewModel? previous) =>
          previous!..update(state),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  ///
  /// Provide a built ViewModel
  ///
  static ContactUsViewModel provide(
    BuildContext context, {
    bool listen = true,
  }) {
    return Provider.of<ContactUsViewModel>(context, listen: listen);
  }

  ///
  void update(AuthState state) async {
    user = state.user;
    notifyListeners();
  }

  void openCreateEmail(BuildContext context) async {
    final name = nameController.text;
    final email = emailController.text;
    final subject = subjectController.text;
    final message = messageController.text;

    try {
      final Uri emailLaunchUri = Uri(
        scheme: 'mailto',
        path: 'crossbordercoders@gmail.com',
        query: encodeQueryParameters(<String, String>{
          'subject': subject,
          'body': 'Name : $name\nEmail : $email\n$message',
        }),
      );
      launchUrl(emailLaunchUri);
    } catch (e) {
      debugPrint('$e');
    }
  }

  String? encodeQueryParameters(Map<String, String> params) {
    return params.entries
        .map(
          (MapEntry<String, String> e) =>
              '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}',
        )
        .join('&');
  }
}
