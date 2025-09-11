import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/home.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/loader.dart';

@RoutePage()
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return HomeViewModel.buildWithProvider(
      builder: (_, _) {
        return Home();
      },
    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    HomeViewModel model = HomeViewModel.provide(context);

    return Scaffold(
      backgroundColor: const Color(0xFFFDF9F7),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Your Outfit for Today 👗✨",
          style: TextStyle(
            fontFamily: "PlaywriteUSTrad",
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ),
      body: CustomPaint(
        painter: DotBackgroundPainter(),
        child: SafeArea(
          child: RefreshIndicator(
            onRefresh: () async {
              model.getHome(context);
            },
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Subtitle moved under AppBar
                  const SizedBox(height: 24),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      "Based on your wardrobe",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: "PlaywriteUSModern",
                        color: Colors.grey.shade700,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Outfit Grid
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.08),
                          spreadRadius: 1,
                          blurRadius: 6,
                          offset: const Offset(0, 3), // subtle shadow below
                        ),
                      ],
                    ),
                    child: model.loading
                        ? SizedBox(
                            height: 300,
                            child: Center(child: Loader()),
                          )
                        : GridView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  mainAxisSpacing: 16,
                                  crossAxisSpacing: 16,
                                  childAspectRatio: 0.8,
                                ),
                            itemBuilder: (context, index) {
                              final outfit =
                                  (index >= 0 && index < model.outfits.length)
                                  ? model.outfits[index]
                                  : null;

                              return GestureDetector(
                                onTap: outfit != null
                                    ? () {
                                        model.navigateToOutfitDetail(
                                          context,
                                          outfit,
                                        );
                                      }
                                    : null,
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(
                                          alpha: 0.08,
                                        ),
                                        spreadRadius: 1,
                                        blurRadius: 6,
                                        offset: const Offset(
                                          0,
                                          3,
                                        ), // subtle shadow below
                                      ),
                                    ],
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(16),
                                    child: Image.network(
                                      outfit?.ai?.original ?? '',
                                      width: 80,
                                      height: 80,
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) =>
                                              ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                                child: Image.asset(
                                                  model.outfitAssets[index],
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                    ),
                                  ),
                                ),
                              );
                            },
                            itemCount: model.outfitAssets.length,
                          ),
                  ),

                  const SizedBox(height: 24.0),

                  // Weather info inside a rounded white card
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Container(
                      alignment: Alignment.center,
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),
                            spreadRadius: 1,
                            blurRadius: 6,
                            offset: const Offset(0, 3), // subtle shadow below
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.cloud_outlined,
                            size: 18,
                            color: Colors.grey,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "${_getCurrentDay()} | Perfect for today’s weather",
                            style: TextStyle(
                              fontFamily: "PlaywriteUSModern",
                              fontSize: 13,
                              color: Colors.grey.shade700,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24.0),

                  // Tutorial Box
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 16.0),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.08),
                          spreadRadius: 1,
                          blurRadius: 6,
                          offset: const Offset(0, 3), // subtle shadow below
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Color(0xFFF2EDEB),
                          radius: 24,
                          child: const Icon(
                            Icons.play_circle_outline,
                            size: 36,
                            color: Color(0xFF44403C),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                "Get Started with waRobe",
                                style: TextStyle(
                                  fontFamily: "PlaywriteUSModern",
                                  fontSize: 16,
                                  color: Color(0xFF1C1917),
                                ),
                              ),
                              Text(
                                "Watch our quick tutorial to learn the basics.",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontFamily: "PlaywriteUSModern",
                                  color: Color(0xFF57534E),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Alternative Looks
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        "Your Closets",
                        style: TextStyle(
                          fontFamily: "PlaywriteUSTrad",
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    child: model.loading
                        ? SizedBox(
                            height: 224,
                            child: Center(child: Loader()),
                          )
                        : SizedBox(
                            height: 224,
                            child: ListView.separated(
                              padding: EdgeInsets.symmetric(horizontal: 16),
                              separatorBuilder: (context, index) =>
                                  SizedBox(width: 12),
                              scrollDirection: Axis.horizontal,
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                final item = model.closets[index];

                                return GestureDetector(
                                  onTap: () => model.navigateToClosetDetail(
                                    context,
                                    item,
                                  ),
                                  child: _buildAlternativeLook(
                                    "${item.name}",
                                    item.image?.original ?? item.defaultImage,
                                  ),
                                );
                              },
                              itemCount: model.closets.length,
                            ),
                          ),
                  ),

                  const SizedBox(height: 24),

                  // Buttons
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          model.showCreateOutfitDialog(context);
                        },
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          fixedSize: Size(
                            MediaQuery.of(context).size.width,
                            48, // 🔹 fixed height
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          backgroundColor: Color(0xFFFDBA74),
                        ),
                        icon: Icon(
                          MdiIcons.creationOutline,
                          color: Colors.white,
                        ),
                        label: const Text(
                          "Generate Outfit",
                          style: TextStyle(
                            fontFamily: "PlaywriteUSModern",
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAlternativeLook(String title, String? image) {
    return SizedBox(
      width: 160,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              width: 160,
              height: 192,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16), // Rounded corners
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    spreadRadius: 1,
                    blurRadius: 6,
                    offset: const Offset(0, 3), // subtle shadow below
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(16)),
                child: Image.network(
                  image ?? '',
                  fit: BoxFit.cover,
                  width: 160,
                  height: 192,
                  errorBuilder: (context, error, stackTrace) => Center(
                    child: Image.asset(
                      "assets/images/placeholder.png",
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.start,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: const TextStyle(
              fontFamily: "PlaywriteUSModern",
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

String _getCurrentDay() {
  final now = DateTime.now();
  const days = [
    "Sunday",
    "Monday",
    "Tuesday",
    "Wednesday",
    "Thursday",
    "Friday",
    "Saturday",
  ];
  return days[now.weekday % 7]; // weekday goes 1 (Mon) → 7 (Sun)
}

/// Background Painter for dotted pattern
class DotBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const double spacing = 20;
    final paint = Paint()
      ..color = Colors.grey.withValues(alpha: 0.15)
      ..style = PaintingStyle.fill;

    for (double y = 0; y < size.height; y += spacing) {
      for (double x = 0; x < size.width; x += spacing) {
        canvas.drawCircle(Offset(x, y), 2, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
