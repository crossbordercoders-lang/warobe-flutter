import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wardrobe_flutter/app/kernel/routing/app.router.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/profile.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/dot.background.painter.dart';

@RoutePage()
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileViewModel.buildWithProvider(
      builder: (_, _) {
        return _Profile();
      },
    );
  }
}

class _Profile extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    ProfileViewModel model = ProfileViewModel.provide(context);

    return Scaffold(
      backgroundColor: const Color(0xfff8f3ef),
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.black),
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarBrightness: Brightness.light,
        ),
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: const Text(
          "Account",
          style: TextStyle(
            fontFamily: "PlaywriteUSTrad",
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.black87,
          ),
        ),
      ),
      body: CustomPaint(
        painter: DotBackgroundPainter(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              /// Profile Row
              Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundImage: NetworkImage(
                      model.user?.avatar ?? '',
                    ), // your image
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${model.user?.firstName} ${model.user?.lastName}",
                        style: TextStyle(
                          fontFamily: "PlaywriteUSModern",
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: Color(0xFF121417),
                        ),
                      ),
                      Text(
                        "${model.user?.email}",
                        style: TextStyle(
                          fontFamily: "PlaywriteUSModern",
                          fontSize: 13,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 24),

              /// Menu Items
              _buildMenuItem(Icons.lock_outline, "Update Password"),
              _buildMenuItem(
                Icons.wallet_outlined,
                "My Credits",
                onTap: () {
                  context.router.push(MyCreditsRoute());
                },
              ),
              _buildMenuItem(Icons.notifications_none, "Notifications"),
              _buildMenuItem(Icons.settings_outlined, "Preferences"),
              _buildMenuItem(Icons.shield_outlined, "Privacy"),
              _buildMenuItem(Icons.help_outline, "Help"),
              _buildMenuItem(Icons.info_outline, "About"),

              const Spacer(),

              // App Version
              if (model.appVersion.isNotEmpty)
                Text(
                  "App Version: ${model.appVersion}",
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    fontFamily: "PlaywriteUSModern",
                  ),
                ),

              const Spacer(),

              /// Logout Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => model.handleLogout(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF2B77A),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    elevation: 0,
                  ),
                  child: const Text(
                    "Logout",
                    style: TextStyle(
                      fontFamily: "PlaywriteUSModern",
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: Color(0xFF121417), size: 20),
            const SizedBox(width: 12),
            Text(
              title,
              style: const TextStyle(
                fontFamily: "PlaywriteUSModern",
                fontSize: 15,
                color: Color(0xFF121417),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
