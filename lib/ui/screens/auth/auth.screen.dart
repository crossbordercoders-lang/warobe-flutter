import 'dart:developer';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl_mobile_field/intl_mobile_field.dart';
import 'package:wardrobe_flutter/app/kernel/routing/app.router.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/auth/auth.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/text_variant.dart';

@RoutePage()
class AuthScreen extends StatelessWidget {
  ///
  /// Constructor
  ///
  const AuthScreen({super.key, this.onAuthenticated, this.toRegistration});

  /// callback called when authentication succeed
  final void Function()? onAuthenticated;

  /// bool to display button to registration
  final bool? toRegistration;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AuthViewModel.buildWithProvider(
        builder: (_, __) {
          return _LoginBody();
        },
      ),
      backgroundColor: const Color(0xFFFFFFFF),
    );
  }
}

class _LoginBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final AuthViewModel model = AuthViewModel.provide(context);
    return model.isBlocked
        ? const Center(child: CircularProgressIndicator())
        : Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              actions: [
                TextButton.icon(
                  onPressed: () {
                    AutoRouter.of(context).push(ImageCombinationRoute());
                  },
                  icon: Icon(Icons.settings),
                  label: TextVariant(
                    'Setup!',
                    variantType: TextVariantType.titleLarge,
                    color: Colors.black,
                    fontWeight: FontWeight.w300,
                    fontSize: 16,
                  ),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                  ),
                ),
              ],
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 16,
                  top: 32,
                  right: 16,
                  bottom: 16,
                ),
                child: Column(
                  children: <Widget>[
                    Align(
                      alignment: Alignment.center,
                      child: Image.asset(
                        'assets/icon/icon.png',
                        width: 150,
                        height: 150,
                      ),
                    ),
                    const SizedBox(height: 32),
                    Column(
                      children: <Widget>[
                        Align(
                          alignment: Alignment.centerLeft,
                          child: TextVariant(
                            'Welcome!',
                            variantType: TextVariantType.titleLarge,
                            fontWeight: FontWeight.w300,
                            fontSize: 20,
                          ),
                        ),
                        const SizedBox(height: 40),

                        IntlMobileField(
                          initialValue: "+91",
                          initialCountryCode: 'IN',
                          languageCode: "en",
                          decoration: InputDecoration(
                            isDense: true,
                            labelText: 'Mobile Number',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20.0),
                              borderSide: BorderSide(
                                color: Colors.grey.withValues(alpha: 0.5),
                              ),
                            ),
                            hintStyle: TextStyle(
                              fontSize: 16,
                              color: Theme.of(
                                context,
                              ).primaryColor.withValues(alpha: 0.5),
                            ),
                            labelStyle: TextStyle(
                              fontSize: 16,
                              color: Theme.of(
                                context,
                              ).primaryColor.withValues(alpha: 0.5),
                            ),
                          ),
                          style: TextStyle(
                            fontSize: 16,
                            color: Theme.of(context).primaryColor,
                          ),
                          disableLengthCounter: true,
                          textInputAction: TextInputAction.next,
                          keyboardType: TextInputType.phone,
                          controller: model.userIdController,
                          onCountryChanged: (country) {
                            log('Country changed to: ${country.name}');
                            model.selectedCountry(country);
                          },
                          onChanged: (mobile) {
                            model.completeMobile(mobile);
                          },
                          invalidNumberMessage:
                              'Please enter a valid mobile number',
                          showFieldCountryFlag: false, // 👈 Hides the flag
                        ),

                        const SizedBox(height: 16),
                        TextFormField(
                          textInputAction: TextInputAction.done,
                          controller: model.passwordController,
                          obscureText: model.obscureText,
                          style: TextStyle(
                            fontSize: 16,
                            color: Theme.of(context).primaryColor,
                          ),
                          decoration: InputDecoration(
                            labelText: "Password",
                            hintStyle: TextStyle(
                              fontSize: 16,
                              color: Theme.of(
                                context,
                              ).primaryColor.withValues(alpha: 0.5),
                            ),
                            labelStyle: TextStyle(
                              fontSize: 16,
                              color: Theme.of(
                                context,
                              ).primaryColor.withValues(alpha: 0.5),
                            ),
                            isDense: true,

                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20.0),
                              borderSide: BorderSide(
                                color: Colors.grey.withValues(alpha: 0.5),
                              ),
                            ),
                            suffixIcon: IconButton(
                              icon: Icon(
                                model.obscureText
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                              ),
                              onPressed: () {
                                model.updateVisibility(!model.obscureText);
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            onPressed: () {
                              model.handleLogin(context);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Theme.of(context).primaryColor,
                            ),
                            child: TextVariant(
                              'Login',
                              variantType: TextVariantType.labelLarge,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
  }
}
