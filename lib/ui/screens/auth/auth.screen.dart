import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/auth/auth.viewmodel.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';

@RoutePage()
class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AuthViewModel.buildWithProvider(
        builder: (_, __) {
          return const _LoginBody();
        },
      ),
      backgroundColor: const Color(0xFFFDF8F6), // light cream background
    );
  }
}

class _LoginBody extends StatelessWidget {
  const _LoginBody({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthViewModel model = AuthViewModel.provide(context);

    return SingleChildScrollView(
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
                margin: const EdgeInsets.symmetric(horizontal: 48),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 28,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Phone Number
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                            spreadRadius: -2,
                          ),
                        ],
                      ),
                      child: TextFormField(
                        controller: model.userIdController,
                        keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                          hintText: "Phone Number",
                          hintStyle: const TextStyle(
                            fontSize: 16,
                            fontFamily: "PlaywriteUSModern",
                            fontWeight: FontWeight.w400,
                            // equivalent to normal
                            color: Colors.black54,
                            backgroundColor: Colors.white,
                          ),
                          prefixIcon: const Icon(
                            Icons.phone,
                            color: Colors.black54,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 22,
                            horizontal: 16,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Password
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                            spreadRadius: -2,
                          ),
                        ],
                      ),
                      child: TextFormField(
                        controller: model.passwordController,
                        obscureText: model.obscureText,
                        // hides/shows password
                        keyboardType: TextInputType.text,
                        // ✅ use text, not visiblePassword
                        enableSuggestions: false,
                        // prevent auto-suggestions
                        autocorrect: false,
                        // prevent autocorrect
                        decoration: InputDecoration(
                          hintText: "Password",
                          hintStyle: const TextStyle(
                            fontSize: 16,
                            fontFamily: "PlaywriteUSModern",
                            fontWeight: FontWeight.w400, // equivalent to normal
                            color: Colors.black54,
                          ),
                          prefixIcon: const Icon(
                            Icons.lock,
                            color: Colors.black54,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 22,
                            horizontal: 16,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                            borderSide: BorderSide.none,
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
                    ),

                    const SizedBox(height: 12),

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

                    const SizedBox(height: 16),

                    // Login Button
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          model.handleLogin(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF3B772),
                          // peach-orange button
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
    );
  }
}
