import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/auth/forgot.password.viewmodel.dart';
import 'package:wardrobe_flutter/ui/screens/auth/sub/login.widget.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/custom.phone.form.field.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/dot.background.painter.dart';

@RoutePage()
class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomPaint(
        painter: DotBackgroundPainter(),
        child: ForgotPasswordViewModel.buildWithProvider(
          builder: (_, _) {
            return const _LoginBody();
          },
        ),
      ),
      backgroundColor: const Color(0xFFFDF8F6), // light cream background
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.black87),
        title: Text(
          "Forgot Password",
          style: TextStyle(
            fontFamily: "PlaywriteUSTrad",
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }
}

class _LoginBody extends StatelessWidget {
  const _LoginBody();

  @override
  Widget build(BuildContext context) {
    final ForgotPasswordViewModel model = ForgotPasswordViewModel.provide(
      context,
    );

    return SafeArea(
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

          LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      // ✅ Centers content vertically
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        LoginWidget(),

                        const SizedBox(height: 24),

                        // 🔑 Login Card
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 24),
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
                          child: Form(
                            key: model.formKey,
                            child: Column(
                              children: [
                                // 📱 Phone field
                                CustomPhoneFormField(
                                  validator: PhoneValidator.compose([
                                    PhoneValidator.required(context),
                                    PhoneValidator.validMobile(context),
                                  ]),
                                  initialValue: model.initialNumber,
                                  onChanged: (phoneNumber) =>
                                      model.updatePhone(phoneNumber),
                                ),

                                const SizedBox(height: 8),

                                // Login Button
                                ElevatedButton(
                                  onPressed: () {
                                    model.handleForgotPassword(context);
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFFFDBA74),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                    minimumSize: const Size.fromHeight(48),
                                    elevation: 3,
                                  ),
                                  child: const Text(
                                    "Send",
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
                        ),

                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
