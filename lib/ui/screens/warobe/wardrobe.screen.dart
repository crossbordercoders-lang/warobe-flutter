import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class WardrobeScreen extends StatelessWidget {
  const WardrobeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final looks = [
      {"title": "Vintage Chic", "image": "https://cdn.pixabay.com/photo/2023/11/06/06/24/woman-8368918_1280.jpg"},
      {"title": "Boho Vibes", "image": "https://cdn.pixabay.com/photo/2023/05/31/07/12/woman-8030684_1280.jpg"},
      {"title": "Street Style", "image": "https://cdn.pixabay.com/photo/2021/07/27/13/40/woman-6496881_1280.jpg"},
      {"title": "Classic Elegance", "image": "https://cdn.pixabay.com/photo/2021/03/26/11/40/fashion-6125689_960_720.jpg"},
      {"title": "Retro Glam", "image": "https://cdn.pixabay.com/photo/2020/08/04/13/47/woman-5462895_1280.jpg"},
      {"title": "Casual Cool", "image": "https://cdn.pixabay.com/photo/2015/07/09/00/29/woman-837156_1280.jpg"},
      {"title": "Casual Cool", "image": "https://cdn.pixabay.com/photo/2023/12/23/22/15/teen-photo-8466399_1280.jpg"},
      {"title": "Casual Cool", "image": "https://cdn.pixabay.com/photo/2017/03/01/19/34/man-2109428_1280.jpg"},
      {"title": "Casual Cool", "image": "https://cdn.pixabay.com/photo/2022/08/22/11/04/skate-7403432_1280.jpg"},
      {"title": "Casual Cool", "image": "https://cdn.pixabay.com/photo/2025/03/03/13/49/little-girl-9444205_1280.jpg"},
      {"title": "Casual Cool", "image": "https://cdn.pixabay.com/photo/2015/04/24/20/58/girl-738303_1280.jpg"},
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Saved Looks",
          style: TextStyle(
            fontFamily: "PlaywriteUSTrad",
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Color(0xFF121417),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Color(0xFF121417)),
            onPressed: () {
              // Add new look
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "My Looks",
              style: TextStyle(
                fontFamily: "PlaywriteUSModern",
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: Color(0xFF121417),
              ),
            ),
            const SizedBox(height: 12),

            /// Grid List
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.zero,
                physics: const BouncingScrollPhysics(),
                itemCount: looks.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.75,
                ),
                itemBuilder: (context, index) {
                  final look = looks[index];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// Outfit Image
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            look["image"]!,
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),

                      /// Outfit Title
                      Text(
                        look["title"]!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: "PlaywriteUSModern",
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF121417),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
