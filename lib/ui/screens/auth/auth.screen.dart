import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show FilteringTextInputFormatter;
import 'package:phone_form_field/phone_form_field.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/auth/auth.viewmodel.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/dot.background.painter.dart';

@RoutePage()
class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AuthViewModel.buildWithProvider(
        builder: (_, _) {
          return const _LoginBody();
        },
      ),
      backgroundColor: const Color(0xFFFDF8F6), // light cream background
    );
  }
}

class _LoginBody extends StatelessWidget {
  const _LoginBody();

  @override
  Widget build(BuildContext context) {
    final AuthViewModel model = AuthViewModel.provide(context);

    return CustomPaint(
      painter: DotBackgroundPainter(),
      child: SingleChildScrollView(
        child: Stack(
          children: [
            Image.asset(
              "assets/login/login_bg.png",
              fit: BoxFit.cover, // keeps aspect ratio
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 80),

                // Top Fashion Illustration
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 48.0),
                    child: Image.asset(
                      "assets/login/login_banner.png",
                      fit: BoxFit.contain, // keeps aspect ratio
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Welcome Back Title
                RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      fontFamily: "PlaywriteUSTrad",
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    children: [TextSpan(text: "Welcome Back 👋")],
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "Login to continue your style journey.",
                  style: TextStyle(
                    fontFamily: "PlaywriteUSModern",
                    fontSize: 18,
                    color: Colors.black54,
                  ),
                ),

                const SizedBox(height: 32),

                // Login Card
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 24,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.08),
                        spreadRadius: 1.5,
                        blurRadius: 8,
                        offset: const Offset(0, 4), // subtle shadow below
                      ),
                    ],
                  ),
                  child: Form(
                    key: model.formKey,
                    child: Column(
                      children: [
                        // Phone Number
                        PhoneFormField(
                          validator: PhoneValidator.compose([
                            PhoneValidator.required(context),
                            PhoneValidator.validMobile(context),
                          ]),

                          initialValue: model.initialNumber,

                          countrySelectorNavigator:
                              const CountrySelectorNavigator.dialog(),
                          onChanged: (phoneNumber) =>
                              model.updatePhone(phoneNumber),

                          enabled: true,
                          isCountrySelectionEnabled: true,
                          isCountryButtonPersistent: true,

                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: "PlaywriteUSModern",
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                          ),
                          // controller: model.mobileController,
                          decoration: InputDecoration(
                            isDense: true,
                            fillColor: Colors.white,
                            filled: true,
                            errorText: '',
                            hintText: 'Mobile Number',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(18),
                              borderSide: BorderSide.none,
                            ),
                            hintStyle: TextStyle(
                              fontSize: 16,
                              fontFamily: "PlaywriteUSModern",
                              fontWeight: FontWeight.w400,
                              color: Colors.black54,
                            ),
                            labelStyle: TextStyle(
                              fontSize: 16,
                              fontFamily: "PlaywriteUSModern",
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 16,
                              horizontal: 16,
                            ),
                          ),
                        ),

                        // Password
                        TextFormField(
                          controller: model.passwordController,
                          obscureText: model.obscureText,
                          keyboardType: TextInputType.text,
                          enableSuggestions: false,
                          autocorrect: false,
                          validator: (v) {
                            if (v == null || v.isEmpty) {
                              return "Password should not be blank";
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            hintText: "Password",
                            hintStyle: TextStyle(
                              fontSize: 16,
                              fontFamily: "PlaywriteUSModern",
                              fontWeight: FontWeight.w400,
                              color: Colors.black54,
                            ),
                            labelStyle: TextStyle(
                              fontSize: 16,
                              fontFamily: "PlaywriteUSModern",
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                            prefixIcon: const Icon(
                              Icons.lock,
                              color: Colors.black54,
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(18),
                              borderSide: BorderSide.none,
                            ),
                            isDense: true,
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 16,
                              horizontal: 16,
                            ),
                            suffixIcon: IconButton(
                              icon: Icon(
                                model.obscureText
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: Colors.grey,
                              ),
                              onPressed: () {
                                model.updateVisibility(!model.obscureText);
                              },
                            ),
                          ),
                        ),

                        // Forgot Password
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {},
                            child: const Text(
                              "Forgot Password?",
                              style: TextStyle(
                                fontSize: 14,
                                fontFamily: "PlaywriteUSModern",
                                fontWeight: FontWeight.normal,
                                color: Colors.black54,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 8),

                        // Login Button
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            onPressed: () {
                              model.handleLogin(context);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(
                                0xFFFDBA74,
                              ), // peach-orange button
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24),
                              ),
                              elevation: 3,
                            ),
                            child: const Text(
                              "Login",
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: "PlaywriteUSModern",
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Signup Text
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don’t have an account? ",
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 16,
                        fontFamily: "PlaywriteUSModern",
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        NavigationHelper.navigateToSignUp(context);
                      },
                      child: const Text(
                        "Sign up",
                        style: TextStyle(
                          color: Colors.black,
                          fontFamily: "PlaywriteUSModern",
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          decoration: TextDecoration.underline, // ✅ easier way
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
