import 'package:auto_route/auto_route.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:wardrobe_flutter/core/data/resources/enums/gender.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/auth/register.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/custom.gender.drop.down.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/custom.input.form.field.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/custom.password.form.field.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/custom.phone.form.field.dart';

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
      backgroundColor: const Color(0xFFFDF9F6), // light beige background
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
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,

          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/images/bg_white.png',
                fit: BoxFit.cover,
                opacity: AlwaysStoppedAnimation(0.4),
              ),
            ),

            KeyboardActions(
              config: model.buildKeyboardConfig(context),
              child: SingleChildScrollView(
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
                        padding: const EdgeInsets.all(16),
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
                            CustomInputFormField(
                              hint: 'Username',
                              controller: model.usernameController,
                              icon: Icons.person_outlined,
                              focusNode: model.usernameNode,
                              validator: (v) =>
                                  v!.isEmpty ? "Username is required" : null,
                            ),
                            CustomInputFormField(
                              hint: "First Name",
                              controller: model.firstNameController,
                              icon: Icons.badge_outlined,
                              focusNode: model.firstNameNode,
                              validator: (v) =>
                                  v!.isEmpty ? "First name is required" : null,
                            ),
                            CustomInputFormField(
                              hint: "Last Name",
                              controller: model.lastNameController,
                              icon: Icons.badge_outlined,
                              focusNode: model.lastNameNode,
                              validator: (v) =>
                                  v!.isEmpty ? "Last name is required" : null,
                            ),
                            CustomGenderDropdown(
                              label: 'Gender',
                              items: Gender.values.toList(),
                              value: model.gender,
                              onChanged: (value) => model.updateGender(value),
                            ),
                            CustomInputFormField(
                              hint: "Email",
                              controller: model.emailController,
                              icon: Icons.email_outlined,
                              focusNode: model.emailNode,
                              keyboardType: TextInputType.emailAddress,
                              validator: (v) {
                                if (v == null || v.isEmpty) {
                                  return "Email is required";
                                }
                                final emailRegex = RegExp(
                                  r'^[^@]+@[^@]+\.[^@]+',
                                );
                                return emailRegex.hasMatch(v)
                                    ? null
                                    : "Enter a valid email address";
                              },
                            ),
                            CustomPhoneFormField(
                              validator: PhoneValidator.compose([
                                PhoneValidator.required(context),
                                PhoneValidator.validMobile(context),
                              ]),
                              initialValue: model.initialNumber,
                              onChanged: (phoneNumber) =>
                                  model.updatePhone(phoneNumber),
                            ),
                            CustomPasswordFormField(
                              hint: "Password",
                              controller: model.passwordController,
                              icon: Icons.lock_outlined,
                              focusNode: model.passwordNode,
                              obscureText: model.obscureText,
                              validator: (v) {
                                if (v == null || v.isEmpty) {
                                  return "Password required";
                                } else if (v.length < 8) {
                                  return "Password must be at least 8 chars";
                                }
                                return null;
                              },
                              suffixIcon: IconButton(
                                icon: Icon(
                                  model.obscureText
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: Colors.grey,
                                ),
                                onPressed: () {
                                  model.updateVisibilityPassword(
                                    !model.obscureText,
                                  );
                                },
                              ),
                            ),
                            CustomPasswordFormField(
                              hint: "Confirm Password",
                              controller: model.confirmPasswordController,
                              icon: Icons.lock_outlined,
                              focusNode: model.confirmPasswordNode,
                              obscureText: model.obscureTextConfirmPassword,
                              validator: (v) {
                                if (v == null || v.isEmpty) {
                                  return "Confirm password required";
                                } else if (v != model.passwordController.text) {
                                  return "Confirmation password does not match the password";
                                }
                                return null;
                              },
                              suffixIcon: IconButton(
                                icon: Icon(
                                  model.obscureTextConfirmPassword
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: Colors.grey,
                                ),
                                onPressed: () {
                                  model.updateVisibilityConfirmPassword(
                                    !model.obscureTextConfirmPassword,
                                  );
                                },
                              ),
                            ),
                            CustomInputFormField(
                              hint: "Birth Year",
                              controller: model.birthYearController,
                              icon: Icons.calendar_today_outlined,
                              focusNode: model.birthYearNode,
                              keyboardType: TextInputType.number,
                              validator: (v) {
                                if (v == null || v.isEmpty) {
                                  return "Birth year required";
                                }

                                // Must be exactly 4 digits
                                if (!RegExp(r'^\d{4}$').hasMatch(v)) {
                                  return "Enter 4-digit year";
                                }

                                final year = int.tryParse(v);
                                final currentYear = DateTime.now().year;
                                final minYear = 1900;
                                final maxAllowedYear =
                                    currentYear - 18; // Must be 18+

                                if (year == null ||
                                    year < minYear ||
                                    year > maxAllowedYear) {
                                  return "Enter valid year (18+ only)";
                                }

                                return null;
                              },
                              maxLength: 4,
                              style: TextStyle(
                                fontSize: 12,
                                fontFamily: "PlaywriteUSModern",
                                fontWeight: FontWeight.w400,
                                color: Colors.black,
                              ),
                              hintStyle: TextStyle(
                                fontSize: 12,
                                fontFamily: "PlaywriteUSModern",
                                fontWeight: FontWeight.w400,
                                color: Colors.black54,
                              ),
                              labelStyle: TextStyle(
                                fontSize: 12,
                                fontFamily: "PlaywriteUSModern",
                                fontWeight: FontWeight.w400,
                                color: Colors.black,
                              ),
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
                                backgroundColor: const Color(0xFFFDBA74),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                minimumSize: const Size.fromHeight(48),
                                elevation: 3,
                              ),
                              child: const Text(
                                "Sign Up",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontFamily: "PlaywriteUSModern",
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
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
                                color: Color(0xFFFDBA74),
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

                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
