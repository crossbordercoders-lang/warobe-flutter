import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/contact.us.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/custom.text.field.dart';

@RoutePage()
class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ContactUsViewModel.buildWithProvider(
      builder: (_, _) => const _MyCredits(),
    );
  }
}

class _MyCredits extends StatelessWidget {
  const _MyCredits();

  @override
  Widget build(BuildContext context) {
    ContactUsViewModel model = ContactUsViewModel.provide(context);

    return Scaffold(
      backgroundColor: const Color(0xfff8f3ef),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Contact us",
          style: TextStyle(
            fontFamily: "PlaywriteUSModern",
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF121417),
          ),
        ),
        iconTheme: IconThemeData(color: Colors.black87),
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

            SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              padding: const EdgeInsets.all(16),
              child: Form(
                key: model.formKey,
                child: Column(
                  children: [
                    CustomTextField(
                      label: "Name",
                      hint: "Enter your name",
                      controller: model.nameController,
                      keyboardType: TextInputType.name,
                      validator: (v) => v!.isEmpty ? "Name is required" : null,
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    SizedBox(height: 16),
                    CustomTextField(
                      label: "Email",
                      hint: "Enter your email",
                      controller: model.emailController,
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
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    SizedBox(height: 16),
                    CustomTextField(
                      label: "Subject",
                      hint: "How can we help?",
                      controller: model.subjectController,
                      validator: (v) =>
                          v!.isEmpty ? "Subject is required" : null,
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    SizedBox(height: 16),
                    CustomTextField(
                      label: "Message",
                      hint: "Write your message here...",
                      controller: model.messageController,
                      validator: (v) =>
                          v!.isEmpty ? "Message is required" : null,
                      maxLines: 4,
                      filled: true,
                      fillColor: Colors.white,
                      keyboardType: TextInputType.multiline,
                    ),

                    SizedBox(height: 24),

                    // Send Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          if (model.formKey.currentState!.validate()) {
                            model.openCreateEmail(context);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFDBA74),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          elevation: 3,
                          minimumSize: Size.fromRadius(24),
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
                    ),

                    SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
