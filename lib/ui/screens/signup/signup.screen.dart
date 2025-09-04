import 'dart:developer';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl_mobile_field/intl_mobile_field.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/auth/register.viewmodel.dart';

@RoutePage()
class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return RegisterViewModel.buildWithProvider(
      builder: (_, _) {
        return _Signup();
      },
    );
  }
}

class _Signup extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    RegisterViewModel model = RegisterViewModel.provide(context);

    return Scaffold(
      backgroundColor: const Color(0xFFFDF9F6),
      // light beige background
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Create Account 👋",
          style: TextStyle(
            fontSize: 20,
            fontFamily: "PlaywriteUSTrad",
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        centerTitle: true,
      ),
      body: KeyboardActions(
        config: model.buildKeyboardConfig(context),
        child: Stack(
          children: [
            Image.asset(
              "assets/login/login_bg.png",
              fit: BoxFit.cover, // keeps aspect ratio
            ),
            SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: model.formKey,
                child: Column(
                  children: [
                    Center(
                      child: const Text(
                        "Join us to continue your style journey.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.black54,
                          fontFamily: "PlaywriteUSModern",
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),

                    // Card with form
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          _buildTextField(
                            "Username",
                            model.usernameController,
                            Icons.person,
                            node: model.usernameNode,
                            validator: (v) =>
                                v!.isEmpty ? "Username is required" : null,
                          ),

                          _buildTextField(
                            "First Name",
                            model.firstNameController,
                            Icons.badge,
                            node: model.firstNameNode,
                            validator: (v) =>
                                v!.isEmpty ? "First name is required" : null,
                          ),

                          _buildTextField(
                            "Last Name",
                            model.lastNameController,
                            Icons.badge_outlined,
                            node: model.lastNameNode,
                            validator: (v) =>
                                v!.isEmpty ? "Last name is required" : null,
                          ),

                          _buildDropdown(
                            "Gender",
                            ["Male", "Female", "Other"],
                            model.gender,
                            model,
                          ),

                          _buildTextField(
                            "Email",
                            model.emailController,
                            Icons.email,
                            node: model.emailNode,
                            keyboardType: TextInputType.emailAddress,
                            validator: (v) {
                              if (v == null || v.isEmpty) {
                                return "Email is required";
                              }
                              final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                              return emailRegex.hasMatch(v)
                                  ? null
                                  : "Enter a valid email address";
                            },
                          ),

                          IntlMobileField(
                            languageCode: "en",
                            showDropdownIcon: false,
                            initialCountryCode: model.country?.code,
                            initialValue: '+${model.country?.dialCode}',
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(18),
                              borderSide: BorderSide.none,
                            ),
                            decoration: InputDecoration(
                              isDense: false,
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
                            dropdownTextStyle: TextStyle(
                              fontSize: 16,
                              fontFamily: "PlaywriteUSModern",
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: "PlaywriteUSModern",
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                            disableLengthCounter: true,
                            textInputAction: TextInputAction.next,
                            keyboardType: TextInputType.phone,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            controller: model.phoneController,
                            onCountryChanged: (country) {
                              log('Country changed to: ${country.name}');
                              model.selectedCountry(country);
                            },
                            onChanged: (mobile) {
                              model.completeMobile(mobile);
                            },
                            // invalidNumberMessage:
                            //     'Please enter a valid mobile number',
                            showFieldCountryFlag: false,
                            // 👈 Hides the flag
                            validator: (mobile) {
                              if (mobile == null) {
                                return "Mobile number is required";
                              } else if (mobile.completeNumber.isEmpty) {
                                return "Mobile number is required";
                              }
                              return null;
                            },
                          ),

                          _buildTextField(
                            "Password",
                            model.passwordController,
                            Icons.lock,
                            node: model.passwordNode,
                            obscureText: true,
                            validator: (v) {
                              if (v == null || v.isEmpty) {
                                return "Password required";
                              } else if (v.length < 8) {
                                return "Password must be at least 8 chars";
                              }
                              return null;
                            },
                          ),

                          _buildTextField(
                            "Confirm Password",
                            model.confirmPasswordController,
                            Icons.lock_outline,
                            node: model.confirmPasswordNode,
                            obscureText: true,
                            validator: (v) {
                              if (v == null || v.isEmpty) {
                                return "Confirm your password";
                              } else if (v != model.passwordController.text) {
                                return "Passwords do not match";
                              }
                              return null;
                            },
                          ),

                          _buildTextField(
                            "Birth Year",
                            model.birthYearController,
                            Icons.calendar_today,
                            node: model.birthYearNode,
                            keyboardType: TextInputType.number,
                            validator: (v) {
                              if (v == null || v.isEmpty) {
                                return "Birth year required";
                              }
                              final year = int.tryParse(v);
                              if (year == null ||
                                  year < 1900 ||
                                  year > DateTime.now().year) {
                                return "Enter valid year";
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 12),

                          Row(
                            children: [
                              Checkbox(
                                value: model.termsAgreed,
                                onChanged: (val) {
                                  model.updateTerms(val);
                                },
                              ),
                              const Expanded(
                                child: Text(
                                  "I agree to the Terms & Conditions",
                                  style: TextStyle(
                                    color: Colors.black87,
                                    fontSize: 14,
                                    fontFamily: "PlaywriteUSModern",
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          ElevatedButton(
                            onPressed: () => model.handleSignUp(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFF7C27D),
                              minimumSize: const Size.fromHeight(50),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text(
                              "Sign Up",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontFamily: "PlaywriteUSModern",
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),
                    RichText(
                      text: TextSpan(
                        text: "Already have an account? ",
                        style: const TextStyle(
                          color: Colors.black87,
                          fontSize: 14,
                          fontFamily: "PlaywriteUSModern",
                        ),
                        children: [
                          TextSpan(
                            text: "Login",
                            style: const TextStyle(
                              color: Color(0xFFF7C27D),
                              decoration: TextDecoration.underline,
                              fontFamily: "PlaywriteUSModern",
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.pop(context);
                              },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Reusable TextField with Material elevation
  Widget _buildTextField(
    String hint,
    TextEditingController controller,
    IconData icon, {
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
    bool obscureText = false,
    bool enabled = true,
    FocusNode? node,
  }) {
    return TextFormField(
      controller: controller,
      focusNode: node,
      keyboardType: keyboardType,
      validator: validator,
      obscureText: obscureText,
      enabled: enabled,
      decoration: InputDecoration(
        hintText: hint,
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
        prefixIcon: Icon(icon, color: Colors.black54),
        filled: true,
        fillColor: Colors.white,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  /// Dropdown field with elevation
  Widget _buildDropdown(
    String label,
    List<String> items,
    String? value,
    RegisterViewModel model,
  ) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      onChanged: (val) => model.updateGender(val),
      items: items
          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
      validator: (v) => v == null ? "$label required" : null,
      decoration: InputDecoration(
        hintText: label,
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
        prefixIcon: const Icon(Icons.wc, color: Colors.black54),
        filled: true,
        fillColor: Colors.white,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
