import 'package:auto_route/auto_route.dart';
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
  String _countryCode = "+91"; // default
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
      backgroundColor: const Color(0xFFF7DFC0),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Sign Up",
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: Form(
        key: _formKey,
        child: KeyboardActions(
          config: _buildKeyboardConfig(context),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.black87, // same dark card as login
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Text(
                    "Create Account",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Fill in your details to sign up",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 24),

                  /// Personal Info
                  _buildTextField("Username", _usernameController,
                      node: _usernameNode,
                      validator: (v) =>
                      v!.isEmpty ? "Username is required" : null),
                  _buildTextField("First Name", _firstNameController,
                      node: _firstNameNode,
                      validator: (v) =>
                      v!.isEmpty ? "First name is required" : null),
                  _buildTextField("Last Name", _lastNameController,
                      node: _lastNameNode,
                      validator: (v) =>
                      v!.isEmpty ? "Last name is required" : null),
                  _buildDropdown("Gender", ["Male", "Female", "Other"],
                          (val) => setState(() => _gender = val), _gender),

                  /// Account Info
                  _buildTextField(
                    "Email",
                    _emailController,
                    node: _emailNode,
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) {
                      if (v == null || v.isEmpty) return "Email required";
                      final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                      return emailRegex.hasMatch(v)
                          ? null
                          : "Enter a valid email";
                    },
                  ),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: _buildTextField(
                          "Code",
                          TextEditingController(text: _countryCode),
                          enabled: false,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        flex: 5,
                        child: _buildTextField(
                          "Phone Number",
                          _phoneController,
                          node: _phoneNode,
                          keyboardType: TextInputType.phone,
                          validator: (v) =>
                          v!.isEmpty ? "Phone number required" : null,
                        ),
                      ),
                    ],
                  ),
                  _buildTextField(
                    "Password",
                    _passwordController,
                    node: _passwordNode,
                    obscureText: true,
                    validator: (v) {
                      if (v == null || v.isEmpty) {
                        return "Password required";
                      } else if (v.length < 6) {
                        return "Password must be at least 6 chars";
                      }
                      return null;
                    },
                  ),
                  _buildTextField(
                    "Confirm Password",
                    _confirmPasswordController,
                    node: _confirmPasswordNode,
                    obscureText: true,
                    validator: (v) {
                      if (v == null || v.isEmpty) {
                        return "Confirm your password";
                      } else if (v != _passwordController.text) {
                        return "Passwords do not match";
                      }
                      return null;
                    },
                  ),
                  _buildTextField(
                    "Birth Year",
                    _birthYearController,
                    node: _birthYearNode,
                    keyboardType: TextInputType.number,
                    validator: (v) {
                      if (v == null || v.isEmpty) return "Birth year required";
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
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  /// Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _clearForm,
                          style: OutlinedButton.styleFrom(
                            minimumSize:
                            const Size.fromHeight(46), // ✅ fixed height
                            side: const BorderSide(color: Colors.white),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Text(
                            "Clear",
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _handleSignup,
                          style: ElevatedButton.styleFrom(
                            minimumSize:
                            const Size.fromHeight(46), // ✅ fixed height
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Text("Sign Up", style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),

                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _clearForm() {
    _formKey.currentState?.reset();
    _usernameController.clear();
    _firstNameController.clear();
    _lastNameController.clear();
    _emailController.clear();
    _phoneController.clear();
    _passwordController.clear();
    _confirmPasswordController.clear();
    _birthYearController.clear();
    setState(() {
      _gender = null;
      _termsAgreed = false;
    });
  }

  void _handleSignup() {
    if (_formKey.currentState?.validate() ?? false) {
      if (!_termsAgreed) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("You must agree to terms")),
        );
        return;
      }
      NavigationHelper.navigateToHomeScreen(context);
    }
  }

  /// Reusable text field with login theme
  Widget _buildTextField(
      String label,
      TextEditingController controller, {
        TextInputType keyboardType = TextInputType.text,
        String? Function(String?)? validator,
        bool obscureText = false,
        bool enabled = true,
        FocusNode? node,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        focusNode: node,
        keyboardType: keyboardType,
        validator: validator,
        obscureText: obscureText,
        enabled: enabled,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),
          filled: true,
          fillColor: Colors.black54,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  /// Dropdown field styled for login theme
  Widget _buildDropdown(
      String label,
      List<String> items,
      ValueChanged<String?> onChanged,
      String? value,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<String>(
        value: value,
        onChanged: onChanged,
        dropdownColor: Colors.black87,
        style: const TextStyle(color: Colors.white),
        validator: (v) => v == null ? "$label required" : null,
        items: items
            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
            .toList(),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),
          filled: true,
          fillColor: Colors.black54,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
