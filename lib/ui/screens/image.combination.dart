import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';

@RoutePage()
class ImageCombinationScreen extends StatefulWidget {
  const ImageCombinationScreen({super.key});

  @override
  State<ImageCombinationScreen> createState() => _ImageCombinationScreenState();
}

class _ImageCombinationScreenState extends State<ImageCombinationScreen>
    with TickerProviderStateMixin {
  final Map<String, List<String>> wardrobe = {
    "pant": [
      "https://picsum.photos/id/1011/400/400",
      "https://picsum.photos/id/1012/400/400",
    ],
    "shirt": [
      "https://picsum.photos/id/1015/400/400",
      "https://picsum.photos/id/1016/400/400",
    ],
    "shoes": [
      "https://picsum.photos/id/1025/400/400",
      "https://picsum.photos/id/1020/400/400",
    ],
    "hat": [
      "https://picsum.photos/id/1033/400/400",
      "https://picsum.photos/id/1035/400/400",
    ],
  };

  String selectedCategory = "pant";
  final Map<String, String> selectedItems = {};

  void addToOutfit(String category, String img) {
    setState(() {
      selectedItems[category] = img;
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Outfit Preview (circle)
          Expanded(
            flex: 2,
            child: Center(
              child: Container(
                width: size.width * 0.7,
                height: size.width * 0.7,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey.shade200,
                  border: Border.all(color: Colors.deepPurple, width: 3),
                ),
                child: ClipOval(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (selectedItems["pant"] != null)
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 500),
                          child: Image.network(
                            selectedItems["pant"]!,
                            key: ValueKey(selectedItems["pant"]),
                            fit: BoxFit.cover,
                          ),
                        ),
                      if (selectedItems["shirt"] != null)
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 500),
                          child: Image.network(
                            selectedItems["shirt"]!,
                            key: ValueKey(selectedItems["shirt"]),
                            fit: BoxFit.cover,
                          ),
                        ),
                      if (selectedItems["shoes"] != null)
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 500),
                          child: Image.network(
                            selectedItems["shoes"]!,
                            key: ValueKey(selectedItems["shoes"]),
                            fit: BoxFit.cover,
                          ),
                        ),
                      if (selectedItems["hat"] != null)
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 500),
                          child: Image.network(
                            selectedItems["hat"]!,
                            key: ValueKey(selectedItems["hat"]),
                            fit: BoxFit.cover,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Category Selector
          Container(
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: wardrobe.keys.map((cat) {
                final isActive = cat == selectedCategory;
                return GestureDetector(
                  onTap: () => setState(() => selectedCategory = cat),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: isActive ? Colors.deepPurple : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        cat.toUpperCase(),
                        style: TextStyle(
                          color: isActive ? Colors.white : Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 8),

          // Wardrobe Carousel
          Container(
            height: 120,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: wardrobe[selectedCategory]!
                  .map((img) => GestureDetector(
                onTap: () => addToOutfit(selectedCategory, img),
                child: Container(
                  width: 100,
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.deepPurple),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(img, fit: BoxFit.cover),
                  ),
                ),
              ))
                  .toList(),
            ),
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
