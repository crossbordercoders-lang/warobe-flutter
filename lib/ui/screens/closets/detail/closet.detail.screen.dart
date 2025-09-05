import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';

@RoutePage()
class ClosetDetailScreen extends StatelessWidget {
  const ClosetDetailScreen({super.key, required this.closet});

  final Closet closet;

  @override
  Widget build(BuildContext context) {
    // Define constants for easy modification
    const int maxVisibleImages = 2;
    const double imageRadius = 20;
    const double overlapAmount = 20; // How much to shift each image to the left

    final width =
        (closet.items.length > maxVisibleImages
                ? maxVisibleImages
                : closet.items.length) *
            overlapAmount +
        (imageRadius * 2 - overlapAmount);

    print('width $width');

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => AutoRouter.of(context).pop(),
        ),
        iconTheme: IconThemeData(color: Colors.black),
        centerTitle: true,
        title: const Text(
          "Closet Detail",
          style: TextStyle(
            fontFamily: "PlaywriteUSTrad",
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.black87,
          ),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Closet Name & Saved Outfits count
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Closet details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${closet.name}",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            fontFamily: "PlaywriteUSModern",
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "${closet.itemCount} item(s) | ${closet.outfitCount} Saved Outfits\nLast updated Aug 25",
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 13,
                            fontFamily: "PlaywriteUSModern",
                          ),
                        ),
                      ],
                    ),
                  ),

                  // 🔹 Saved outfits preview
                  // Check if the closet has items
                  if (closet.items.isNotEmpty) ...{
                    // Use a SizedBox to constrain the size of the Stack
                    SizedBox(
                      // *** THIS IS THE UPDATED LINE ***
                      // If more than 2 items, use a fixed width of 80. Otherwise, calculate it dynamically.
                      width: closet.items.length > 2
                          ? 80.0
                          : (closet.items.length * overlapAmount) +
                                (imageRadius * 2 - overlapAmount),
                      height: imageRadius * 2,
                      // Height is the diameter of the circle
                      child: Stack(
                        children: [
                          // This part remains the same, it creates the visible images
                          ...List.generate(
                            closet.items.length > maxVisibleImages
                                ? maxVisibleImages
                                : closet.items.length,
                            (index) {
                              final item = closet.items[index];
                              return Positioned(
                                left: index * overlapAmount,
                                child: CircleAvatar(
                                  radius: imageRadius,
                                  backgroundImage: NetworkImage(
                                    item.images?.thumb ?? '',
                                  ),
                                  backgroundColor: Colors.white,
                                ),
                              );
                            },
                          ),

                          // This part also remains the same, it conditionally adds the counter
                          if (closet.items.length > maxVisibleImages)
                            Positioned(
                              right:
                                  0, // Using right: 0 works well with a fixed width
                              child: CircleAvatar(
                                backgroundColor: const Color(0xFFF2EDEB),
                                radius: imageRadius,
                                child: Text(
                                  "+${closet.items.length - maxVisibleImages}",
                                  style: const TextStyle(
                                    color: Colors.black54,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: "PlaywriteUSModern",
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  },

                  // if (closet.items.isNotEmpty)
                  //   SizedBox(
                  //     width: 80,
                  //     child: Stack(
                  //       children: [
                  //         OverlappingImages(
                  //           images: closet.items
                  //               .take(2)
                  //               .map((e) => NetworkImage(e.images?.thumb ?? ''))
                  //               .toList(),
                  //           imageRadius: 20,
                  //           overlapOffset: 20,
                  //         ),
                  //         Positioned(
                  //           right: 0,
                  //           child: CircleAvatar(
                  //             backgroundColor: Color(0xFFF2EDEB),
                  //             radius: 20,
                  //             child: Text("+${closet.itemCount - 1}"),
                  //           ),
                  //         ),
                  //       ],
                  //     ),
                  //   ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 🔹 Saved Outfits horizontal scroll
            const Text(
              "Saved Outfits",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                fontFamily: "PlaywriteUSModern",
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 160,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: 5,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  return Container(
                    width: 120,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.grey.shade200,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              "assets/images/outfit${index % 2 + 1}.png",
                              fit: BoxFit.cover,
                              width: double.infinity,
                            ),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.all(6.0),
                          child: Text(
                            "Weekend Vibes",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),

            // 🔹 Generate Outfit Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange.shade200,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 12,
                  ),
                ),
                onPressed: () {},
                child: const Text(
                  "Generate New Outfit",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 🔹 Items Grid
            const Text(
              "Items in this Closet",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                fontFamily: "PlaywriteUSModern",
              ),
            ),
            const SizedBox(height: 10),
            GridView.builder(
              itemCount: 8,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.7,
              ),
              itemBuilder: (context, index) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    "assets/images/item${index % 3 + 1}.png",
                    fit: BoxFit.cover,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
