import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:wardrobe_flutter/core/data/resources/enums/gender.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/edit.profile.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/custom.gender.drop.down.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/custom.input.form.field.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/custom.password.form.field.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/custom.phone.form.field.dart';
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
        iconTheme: IconThemeData(color: Colors.black87),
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
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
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
                                    backgroundColor: Colors.grey[700],
                                    child: ClipOval(
                                      child: Image.network(
                                        model.user?.avatar ?? '',
                                        fit: BoxFit.cover,
                                        width: 96,
                                        height: 96,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                              return Icon(
                                                Icons.person_outlined,
                                                size: 48,
                                                color: Colors.grey[700],
                                              );
                                            },
                                      ),
                                    ),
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
                              padding: EdgeInsets.only(
                                left: 16.0,
                                top: 20.0,
                                right: 16.0,
                                bottom: 8.0,
                              ),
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
                                    validator: (v) => v!.isEmpty
                                        ? "Username is required"
                                        : null,
                                  ),
                                  CustomInputFormField(
                                    hint: "First Name",
                                    controller: model.firstNameController,
                                    icon: Icons.badge_outlined,
                                    focusNode: model.firstNameNode,
                                    validator: (v) => v!.isEmpty
                                        ? "First name is required"
                                        : null,
                                  ),
                                  CustomInputFormField(
                                    hint: "Last Name",
                                    controller: model.lastNameController,
                                    icon: Icons.badge_outlined,
                                    focusNode: model.lastNameNode,
                                    validator: (v) => v!.isEmpty
                                        ? "Last name is required"
                                        : null,
                                  ),
                                  CustomGenderDropdown(
                                    label: 'Gender',
                                    items: Gender.values.toList(),
                                    value: model.gender,
                                    onChanged: (value) =>
                                        model.updateGender(value),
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
                                    enabled: false,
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
                              padding: EdgeInsets.only(
                                left: 16.0,
                                top: 20.0,
                                right: 16.0,
                                bottom: 8.0,
                              ),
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
                                  CustomPasswordFormField(
                                    hint: "New Password",
                                    controller: model.passwordController,
                                    icon: Icons.lock_outlined,
                                    focusNode: model.passwordNode,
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

                                  CustomPasswordFormField(
                                    hint: "Confirm New Password",
                                    controller: model.confirmPasswordController,
                                    icon: Icons.lock_outlined,
                                    focusNode: model.confirmPasswordNode,
                                    obscureText:
                                        model.obscureTextConfirmPassword,
                                    validator: (v) {
                                      if ((v == null || v.isEmpty) &&
                                          model
                                              .passwordController
                                              .text
                                              .isEmpty) {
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
                ],
              ),
            ),
    );
  }
}
