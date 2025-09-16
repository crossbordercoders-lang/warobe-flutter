import 'package:auto_route/auto_route.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/auth/register.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/dot.background.painter.dart';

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
      body: CustomPaint(
        painter: DotBackgroundPainter(),
        child: KeyboardActions(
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
                              ["Male", "Female"],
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
                                final emailRegex = RegExp(
                                  r'^[^@]+@[^@]+\.[^@]+',
                                );
                                return emailRegex.hasMatch(v)
                                    ? null
                                    : "Enter a valid email address";
                              },
                            ),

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
                                fontSize: 12,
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
                                  fontSize: 14,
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
                                contentPadding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                  horizontal: 16,
                                ),
                              ),
                            ),

                            _buildTextFieldPassword(
                              "Password",
                              model.passwordController,
                              Icons.lock,
                              node: model.passwordNode,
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

                            _buildTextFieldPassword(
                              "Confirm Password",
                              model.confirmPasswordController,
                              Icons.lock_outline,
                              node: model.confirmPasswordNode,
                              obscureText: model.obscureTextConfirmPassword,
                              validator: (v) {
                                if (v == null || v.isEmpty) {
                                  return "Confirm your password";
                                } else if (v != model.passwordController.text) {
                                  return "Passwords do not match";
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
                    ],
                  ),
                ),
              ),
            ],
          ),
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
    int? maxLength,
  }) {
    return TextFormField(
      controller: controller,
      focusNode: node,
      keyboardType: keyboardType,
      validator: validator,
      obscureText: obscureText,
      enabled: enabled,
      maxLength: maxLength,
      maxLengthEnforcement: MaxLengthEnforcement.enforced,
      buildCounter:
          (_, {required currentLength, required isFocused, maxLength}) => null,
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
        errorText: "", // Always reserve space for error
      ),
    );
  }

  /// Reusable TextField with Material elevation
  Widget _buildTextFieldPassword(
    String hint,
    TextEditingController controller,
    IconData icon, {
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
    bool obscureText = false,
    bool enabled = true,
    FocusNode? node,
    required IconButton suffixIcon,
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
        errorText: "",
        suffixIcon: suffixIcon,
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
      style: TextStyle(
        fontSize: 14,
        fontFamily: "PlaywriteUSModern",
        fontWeight: FontWeight.w400,
        color: Colors.black,
      ),
      decoration: InputDecoration(
        hintText: label,
        hintStyle: TextStyle(
          fontSize: 14,
          fontFamily: "PlaywriteUSModern",
          fontWeight: FontWeight.w400,
          color: Colors.black54,
        ),
        labelStyle: TextStyle(
          fontSize: 14,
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
        errorText: "", // Always reserve space for error
      ),
    );
  }
}
