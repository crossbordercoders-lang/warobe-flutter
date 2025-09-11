import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/auth/otp.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/dot.background.painter.dart';

@RoutePage()
class OTPScreen extends StatelessWidget {
  const OTPScreen({super.key, required this.isRegister});

  final bool isRegister;

  @override
  Widget build(BuildContext context) {
    return OTPViewModel.buildWithProvider(
      builder: (_, _) {
        return _OTP();
      },
      isRegister: isRegister,
    );
  }
}

class _OTP extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    OTPViewModel model = OTPViewModel.provide(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F2ED),
      body: CustomPaint(
        painter: DotBackgroundPainter(),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => context.router.pop(),
                  ),
                ),
                const SizedBox(height: 40),
                const Text(
                  "Verify Your Phone",
                  style: TextStyle(
                    fontSize: 26,
                    fontFamily: "PlaywriteUSTrad",
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                const Text(
                  "A 6-digit code has been sent to your phone number.",
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: "PlaywriteUSModern",
                    fontWeight: FontWeight.normal,
                    color: Colors.black54,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                Pinput(
                  length: 6,
                  controller: model.otpController,
                  defaultPinTheme: PinTheme(
                    width: 48,
                    height: 56,
                    textStyle: const TextStyle(
                      fontSize: 20,
                      fontFamily: "PlaywriteUSModern",
                      fontWeight: FontWeight.normal,
                      color: Colors.black54,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(width: 1, color: Colors.grey),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () {
                    model.resend(context);
                  },
                  child: const Text(
                    "Resend Code",
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                      fontSize: 14,
                      fontFamily: "PlaywriteUSModern",
                      fontWeight: FontWeight.normal,
                      color: Colors.black54,
                    ),
                  ),
                ),
                const Spacer(),

                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () => model.onVerify(context),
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
                      "Verify",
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
      ),
    );
  }
}
