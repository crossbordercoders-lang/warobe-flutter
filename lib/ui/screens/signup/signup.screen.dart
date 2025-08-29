import 'package:auto_route/auto_route.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';

@RoutePage()
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  final _usernameNode = FocusNode();
  final _firstNameNode = FocusNode();
  final _lastNameNode = FocusNode();
  final _genderNode = FocusNode();
  final _emailNode = FocusNode();
  final _phoneNode = FocusNode();
  final _passwordNode = FocusNode();
  final _confirmPasswordNode = FocusNode();
  final _birthYearNode = FocusNode();

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
  TextEditingController();
  final TextEditingController _birthYearController = TextEditingController();

  String? _gender;
  String _countryCode = "+91";
  bool _termsAgreed = false;

  KeyboardActionsConfig _buildKeyboardConfig(BuildContext context) {
    return KeyboardActionsConfig(
      keyboardActionsPlatform: KeyboardActionsPlatform.ALL,
      keyboardBarColor: Colors.grey[200],
      nextFocus: true,
      actions: [
        KeyboardActionsItem(focusNode: _usernameNode),
        KeyboardActionsItem(focusNode: _firstNameNode),
        KeyboardActionsItem(focusNode: _lastNameNode),
        KeyboardActionsItem(focusNode: _emailNode),
        KeyboardActionsItem(focusNode: _phoneNode),
        KeyboardActionsItem(focusNode: _passwordNode),
        KeyboardActionsItem(focusNode: _confirmPasswordNode),
        KeyboardActionsItem(focusNode: _birthYearNode),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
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
            fontSize: 26,
            fontFamily: "PlaywriteUSModern",
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: KeyboardActions(
          config: _buildKeyboardConfig(context),
          child: Stack(
            children: [Image.asset(
              "assets/login/login_bg.png",
              fit: BoxFit.cover, // keeps aspect ratio
            ),
              SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text(
                    "Join us to continue your style journey.",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.black54,
                      fontFamily: "PlaywriteUSModern",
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
                            "Username", _usernameController, Icons.person,
                            node: _usernameNode,
                            validator: (v) =>
                            v!.isEmpty ? "Username is required" : null),
                        _buildTextField(
                            "First Name", _firstNameController, Icons.badge,
                            node: _firstNameNode,
                            validator: (v) =>
                            v!.isEmpty ? "First name is required" : null),
                        _buildTextField(
                            "Last Name", _lastNameController, Icons.badge_outlined,
                            node: _lastNameNode,
                            validator: (v) =>
                            v!.isEmpty ? "Last name is required" : null),
                        _buildDropdown(
                            "Gender", ["Male", "Female", "Other"], _gender),
                        _buildTextField("Email", _emailController, Icons.email,
                            node: _emailNode,
                            keyboardType: TextInputType.emailAddress,
                            validator: (v) {
                              if (v == null || v.isEmpty) return "Email required";
                              final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                              return emailRegex.hasMatch(v)
                                  ? null
                                  : "Enter a valid email";
                            }),
                        Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: _buildTextField(
                                "Code",
                                TextEditingController(text: _countryCode),
                                Icons.flag,
                                enabled: false,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              flex: 5,
                              child: _buildTextField(
                                "Phone Number",
                                _phoneController,
                                Icons.phone,
                                node: _phoneNode,
                                keyboardType: TextInputType.phone,
                                validator: (v) =>
                                v!.isEmpty ? "Phone number required" : null,
                              ),
                            ),
                          ],
                        ),
                        _buildTextField("Password", _passwordController,
                            Icons.lock,
                            node: _passwordNode,
                            obscureText: true,
                            validator: (v) {
                              if (v == null || v.isEmpty) {
                                return "Password required";
                              } else if (v.length < 6) {
                                return "Password must be at least 6 chars";
                              }
                              return null;
                            }),
                        _buildTextField("Confirm Password",
                            _confirmPasswordController, Icons.lock_outline,
                            node: _confirmPasswordNode,
                            obscureText: true,
                            validator: (v) {
                              if (v == null || v.isEmpty) {
                                return "Confirm your password";
                              } else if (v != _passwordController.text) {
                                return "Passwords do not match";
                              }
                              return null;
                            }),
                        _buildTextField(
                          "Birth Year",
                          _birthYearController,
                          Icons.calendar_today,
                          node: _birthYearNode,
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
                              value: _termsAgreed,
                              onChanged: (val) {
                                setState(() => _termsAgreed = val ?? false);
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
                          onPressed: _handleSignup,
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
                      style: const TextStyle(color: Colors.black87, fontSize: 14, fontFamily: "PlaywriteUSModern"),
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
            ),]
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
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        elevation: 3,
        shadowColor: Colors.black12,
        borderRadius: BorderRadius.circular(12),
        child: TextFormField(
          controller: controller,
          focusNode: node,
          keyboardType: keyboardType,
          validator: validator,
          obscureText: obscureText,
          enabled: enabled,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(
              fontSize: 16,
              color: Colors.black54,
              fontFamily: "PlaywriteUSModern",
            ),
            prefixIcon: Icon(icon, color: Colors.black54),
            filled: true,
            fillColor: Colors.white,
            contentPadding:
            const EdgeInsets.symmetric(vertical: 22, horizontal: 16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ),
    );
  }

  /// Dropdown field with elevation
  Widget _buildDropdown(String label, List<String> items, String? value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        elevation: 3,
        shadowColor: Colors.black12,
        borderRadius: BorderRadius.circular(12),
        child: DropdownButtonFormField<String>(
          value: value,
          onChanged: (val) => setState(() => _gender = val),
          items: items
              .map((e) => DropdownMenuItem(
            value: e,
            child: Text(e),
          ))
              .toList(),
          validator: (v) => v == null ? "$label required" : null,
          decoration: InputDecoration(
            hintText: label,
            hintStyle: const TextStyle(
              fontSize: 16,
              color: Colors.black54,
              fontFamily: "PlaywriteUSModern",
            ),
            prefixIcon: const Icon(Icons.wc, color: Colors.black54),
            filled: true,
            fillColor: Colors.white,
            contentPadding:
            const EdgeInsets.symmetric(vertical: 22, horizontal: 16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ),
    );
  }

  void _handleSignup() {
    NavigationHelper.navigateToHomeScreen(context);
  }
  //   if (_formKey.currentState?.validate() ?? false) {
  //     if (!_termsAgreed) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(content: Text("You must agree to terms")),
  //       );
  //       return;
  //     }
  //     NavigationHelper.navigateToHomeScreen(context);
  //   }
  // }
}