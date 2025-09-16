import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/edit.profile.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/loader.dart';

@RoutePage()
class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return EditProfileViewModel.buildWithProvider(
      builder: (_, _) {
        return _EditProfile();
      },
    );
  }
}

class _EditProfile extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    EditProfileViewModel model = EditProfileViewModel.provide(context);

    return Scaffold(
      backgroundColor: const Color(0xfff8f3ef),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text(
          "Edit Profile",
          style: TextStyle(
            fontSize: 20,
            fontFamily: "PlaywriteUSTrad",
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.black),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: IconButton(
              icon: const Icon(Icons.check),
              onPressed: () {
                model.updateUser(context);
              },
            ),
          ),
        ],
      ),
      body: model.isBlocked
          ? Center(child: Loader())
          : SafeArea(
              child: KeyboardActions(
                config: model.buildKeyboardConfig(context),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Form(
                    key: model.formKey,
                    child: Column(
                      children: [
                        // Profile Picture
                        Center(
                          child: Stack(
                            children: [
                              CircleAvatar(
                                radius: 48,
                                backgroundImage: NetworkImage(
                                  model.user?.avatar ?? '',
                                ),
                                backgroundColor: Colors.grey[200],
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: InkWell(
                                  onTap: () {
                                    model.showImagePickerOptions(context);
                                  },
                                  child: const CircleAvatar(
                                    radius: 18,
                                    backgroundColor: Colors.orange,
                                    child: Icon(
                                      Icons.edit,
                                      color: Colors.white,
                                      size: 18,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 16.0),

                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 16.0),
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
                              SizedBox(height: 16.0),
                              _buildTextField(
                                "Username",
                                model.usernameController,
                                Icons.person_outlined,
                                node: model.usernameNode,
                                validator: (v) =>
                                    v!.isEmpty ? "Username is required" : null,
                              ),
                              _buildTextField(
                                "First Name",
                                model.firstNameController,
                                Icons.badge_outlined,
                                node: model.firstNameNode,
                                validator: (v) => v!.isEmpty
                                    ? "First name is required"
                                    : null,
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
                                Icons.email_outlined,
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

                                enabled: false,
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
                                  enabled: false,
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

                              _buildTextField(
                                "Birth Year",
                                model.birthYearController,
                                Icons.calendar_today_outlined,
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
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Update Password",
                            textAlign: TextAlign.start,
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: "PlaywriteUSModern",
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 16.0),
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
                              const SizedBox(height: 16),

                              _buildTextFieldPassword(
                                "New Password",
                                model.passwordController,
                                Icons.lock_outlined,
                                node: model.passwordNode,
                                obscureText: model.obscureText,
                                validator: (v) {
                                  if (v == null || v.isEmpty) {
                                    return null;
                                  } else if (v.length < 8) {
                                    return "New password must be at least 8 chars";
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
                                "Confirm New Password",
                                model.confirmPasswordController,
                                Icons.lock_outlined,
                                node: model.confirmPasswordNode,
                                obscureText: model.obscureTextConfirmPassword,
                                validator: (v) {
                                  if (v == null || v.isEmpty) {
                                    return null;
                                  } else if (v !=
                                      model.passwordController.text) {
                                    return "Confirmation password does not match the new password";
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
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Delete Account Button
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            minimumSize: const Size.fromHeight(48),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                            elevation: 3,
                          ),
                          icon: const Icon(
                            Icons.delete_forever_outlined,
                            color: Colors.white,
                          ),
                          label: const Text(
                            "Delete Account",
                            style: TextStyle(
                              fontFamily: "PlaywriteUSModern",
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          onPressed: () {
                            model.deleteAccount(context);
                          },
                        ),
                      ],
                    ),
                  ),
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
    EditProfileViewModel model,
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
