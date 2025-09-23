import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wardrobe_flutter/app/kernel/application.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/profile.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/dot.background.painter.dart';

@RoutePage()
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileViewModel.buildWithProvider(
      builder: (_, _) => const _Profile(),
    );
  }
}

class _Profile extends StatelessWidget {
  const _Profile();

  @override
  Widget build(BuildContext context) {
    final model = ProfileViewModel.provide(context);

    return Scaffold(
      backgroundColor: const Color(0xfff8f3ef),
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.black87),
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarBrightness: Brightness.light,
        ),
        backgroundColor: Colors.transparent,
        centerTitle: true,
        elevation: 0,
        title: const Text(
          "Account",
          style: TextStyle(
            fontFamily: "PlaywriteUSModern",
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.black87,
          ),
        ),
      ),
      body: CustomPaint(
        painter: DotBackgroundPainter(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// Profile Header with avatar + edit button
              Stack(
                alignment: Alignment.center,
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
                        errorBuilder: (context, error, stackTrace) {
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
                    child: GestureDetector(
                      onTap: () {
                        model.navigateToEditProfile(context);
                      },
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Color(0xFFF2B77A),
                          shape: BoxShape.circle,
                        ),
                        padding: const EdgeInsets.all(6),
                        child: const Icon(
                          Icons.edit,
                          size: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                "${model.user?.firstName} ${model.user?.lastName}",
                style: const TextStyle(
                  fontFamily: "PlaywriteUSModern",
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 30),

              /// Menu Items
              _buildMenuCard(
                items: [
                  _MenuItemData(
                    Icons.inventory_2_outlined,
                    "My Items",
                    onTap: () {
                      model.navigateToMyItems(context);
                    },
                  ),
                  _MenuItemData(
                    Icons.checkroom_outlined,
                    "My Outfits",
                    onTap: () {
                      model.navigateToMyOutfits(context);
                    },
                  ),
                  _MenuItemData(
                    Icons.wallet_outlined,
                    "My Credits",
                    onTap: () => model.navigateToMyCredits(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildMenuCard(
                items: [
                  _MenuItemData(
                    Icons.info_outlined,
                    "About Us",
                    onTap: () {
                      model.navigateToWebView(
                        context,
                        Application().parameters.aboutUsUrl,
                      );
                    },
                  ),
                  _MenuItemData(
                    Icons.privacy_tip_outlined,
                    "Privacy Policy",
                    onTap: () {
                      model.navigateToWebView(
                        context,
                        Application().parameters.privacyUrl,
                      );
                    },
                  ),
                  _MenuItemData(
                    Icons.mail_outline,
                    "Contact Us",
                    onTap: () => model.navigateToContactUs(context),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              /// Logout Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => model.handleLogout(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFDBA74),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    elevation: 3,
                  ),
                  icon: const Icon(Icons.logout, color: Colors.white),
                  label: const Text(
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

              const SizedBox(height: 12),

              /// App Version
              if (model.appVersion.isNotEmpty)
                Text(
                  "App Version: ${model.appVersion}",
                  style: const TextStyle(
                    fontFamily: "PlaywriteUSModern",
                    color: Colors.grey,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds a card grouping multiple menu items
  Widget _buildMenuCard({required List<_MenuItemData> items}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: items
            .map(
              (item) => InkWell(
                onTap: item.onTap,
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      Icon(item.icon, color: const Color(0xFFF2B77A)),
                      const SizedBox(width: 12),
                      Text(
                        item.title,
                        style: const TextStyle(
                          fontFamily: "PlaywriteUSModern",
                          fontSize: 15,
                          color: Colors.black87,
                        ),
                      ),
                      const Spacer(),
                      const Icon(Icons.chevron_right, color: Colors.grey),
                    ],
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _MenuItemData {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;

  _MenuItemData(this.icon, this.title, {this.onTap});
}
