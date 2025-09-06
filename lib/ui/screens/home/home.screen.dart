import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/home.viewmodel.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';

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
      backgroundColor: const Color(0xfff8f3ef),
      appBar: AppBar(
        backgroundColor: const Color(0xfff8f3ef),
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
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            model.getHome(context);
          },
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Subtitle moved under AppBar
                Padding(
                  padding: const EdgeInsets.only(
                    top: 16.0,
                    left: 16.0,
                    right: 16.0,
                    bottom: 20.0,
                  ),
                  child: Center(
                    child: Text(
                      "Based on your wardrobe and today’s weather",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: "PlaywriteUSModern",
                        color: Colors.grey.shade700,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),

                // Outfit Grid
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: model.loading
                      ? SizedBox(
                          height: 300,
                          child: Center(child: CircularProgressIndicator()),
                        )
                      : GridView.count(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          crossAxisCount: 2,
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          childAspectRatio: 1,
                          children: [
                            if (model.outfits.length == 4) ...{
                              _buildOutfitCard(
                                model.outfits[0].ai?.original ??
                                    "assets/home/top.png",
                              ),
                              _buildOutfitCard(
                                model.outfits[1].ai?.original ??
                                    "assets/home/bottom.png",
                              ),
                              _buildOutfitCard(
                                model.outfits[2].ai?.original ??
                                    "assets/home/shoe.png",
                              ),
                              _buildOutfitCard(
                                model.outfits[3].ai?.original ??
                                    "assets/home/cap.png",
                              ),
                            } else if (model.outfits.length == 3) ...{
                              _buildOutfitCard(
                                model.outfits[0].ai?.original ??
                                    "assets/home/top.png",
                              ),
                              _buildOutfitCard(
                                model.outfits[1].ai?.original ??
                                    "assets/home/bottom.png",
                              ),
                              _buildOutfitCard(
                                model.outfits[2].ai?.original ??
                                    "assets/home/shoe.png",
                              ),
                              _buildOutfitCard("assets/home/cap.png"),
                            } else if (model.outfits.length == 2) ...{
                              _buildOutfitCard(
                                model.outfits[0].ai?.original ??
                                    "assets/home/top.png",
                              ),
                              _buildOutfitCard(
                                model.outfits[1].ai?.original ??
                                    "assets/home/bottom.png",
                              ),
                              _buildOutfitCard("assets/home/shoe.png"),
                              _buildOutfitCard("assets/home/cap.png"),
                            } else if (model.outfits.length == 1) ...{
                              _buildOutfitCard(
                                model.outfits[0].ai?.original ??
                                    "assets/home/top.png",
                              ),
                              _buildOutfitCard("assets/home/bottom.png"),
                              _buildOutfitCard("assets/home/shoe.png"),
                              _buildOutfitCard("assets/home/cap.png"),
                            } else ...{
                              _buildOutfitCard("assets/home/top.png"),
                              _buildOutfitCard("assets/home/bottom.png"),
                              _buildOutfitCard("assets/home/shoe.png"),
                              _buildOutfitCard("assets/home/cap.png"),
                            },
                          ],
                        ),
                ),

                // Weather info inside a rounded white card
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 24.0,
                  ),
                  child: Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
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
                          "${_getCurrentDay()} | Perfect for today’s weather 👌",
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

                // Alternative Looks
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.only(left: 16.0, right: 16.0),
                    child: Text(
                      "My Closets",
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
                          child: Center(child: CircularProgressIndicator()),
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
                                onTap: () => model.navigateToClosetDetail(context, item),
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
                    child: ElevatedButton(
                      onPressed: () {},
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
                        backgroundColor: Colors.transparent,
                      ),
                      child: Ink(
                        decoration: BoxDecoration(
                          image: const DecorationImage(
                            image: AssetImage('assets/images/button.png'),
                            fit: BoxFit.cover,
                          ),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Container(
                          alignment: Alignment.center,
                          child: const Text(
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
                  ),
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        NavigationHelper.navigateToAddItemScreen(context);
                      },
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        side: BorderSide(color: Color(0xFFF3B772)),
                        fixedSize: Size(
                          MediaQuery.of(context).size.width,
                          48, // 🔹 fixed height
                        ),
                      ),
                      child: Text(
                        "My wardrobe",
                        style: TextStyle(
                          fontFamily: "PlaywriteUSModern",
                          fontSize: 16,
                          color: Color(0xFFF3B772),
                          fontWeight: FontWeight.w600,
                        ),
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

  Widget _buildOutfitCard(String? image) {
    if (image?.contains('assets') == true) {
      return Container(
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
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            image!,
            width: 80,
            height: 80,
            fit: BoxFit.contain,
          ),
        ),
      );
    } else {
      return Container(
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
          borderRadius: BorderRadius.circular(16),
          child: Image.network(
            image ?? '',
            width: 80,
            height: 80,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Center(
              child: Image.asset(
                "assets/images/placeholder.png",
                fit: BoxFit.contain,
                color: Colors.black.withValues(alpha: 0.5),
              ),
            ),
          ),
        ),
      );
    }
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
                      fit: BoxFit.contain,
                      color: Colors.black.withValues(alpha: 0.5),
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
