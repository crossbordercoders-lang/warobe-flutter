// lib/outfit_builder_screen.dart

import 'dart:math';

import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/clothing_data.dart';

@RoutePage()
class OutfitChooserScreen extends StatefulWidget {
  const OutfitChooserScreen({super.key});

  @override
  State<OutfitChooserScreen> createState() => _OutfitChooserScreenState();
}

class _OutfitChooserScreenState extends State<OutfitChooserScreen> {
  // State variables
  String _selectedCategory = 'Tops';
  final List<ClothingItem> _selectedItems = [];

  // For animations
  final Map<String, GlobalKey> _itemKeys = {};
  final GlobalKey _centralAreaKey = GlobalKey();
  AnimationInfo? _currentAnimation;

  // Method to handle category selection
  void _onCategorySelected(String category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  // Method to handle item selection/deselection
  void _onItemTapped(ClothingItem item) {
    setState(() {
      if (_selectedItems.any((selected) => selected.id == item.id)) {
        _selectedItems.removeWhere((selected) => selected.id == item.id);
      } else {
        _startFlyAnimation(item);
      }
    });
  }

  void _startFlyAnimation(ClothingItem item) {
    final RenderBox? startBox =
        _itemKeys[item.id]?.currentContext?.findRenderObject() as RenderBox?;
    final RenderBox? centralBox =
        _centralAreaKey.currentContext?.findRenderObject() as RenderBox?;

    if (startBox == null || centralBox == null) return;

    final startPosition = startBox.localToGlobal(Offset.zero);
    final centralPosition = centralBox.localToGlobal(Offset.zero);
    final centralSize = centralBox.size;

    final startRect = Rect.fromLTWH(
      startPosition.dx,
      startPosition.dy,
      startBox.size.width,
      startBox.size.height,
    );

    // Calculate final position in the orbit
    final double radius = 130.0;
    final int count = _selectedItems.length + 1;
    final double angle = (2 * pi * (_selectedItems.length)) / count;
    final double endX =
        centralPosition.dx +
        (centralSize.width / 2) -
        35 +
        (radius * cos(angle));
    final double endY =
        centralPosition.dy +
        (centralSize.height / 2) -
        35 +
        (radius * sin(angle));

    final endRect = Rect.fromLTWH(endX, endY, 70, 70);

    setState(() {
      _currentAnimation = AnimationInfo(
        item: item,
        startRect: startRect,
        endRect: endRect,
      );
      // Temporarily add item to calculate its end position correctly
      _selectedItems.add(item);
    });

    // After animation, clear the animation object
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _currentAnimation = null;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<ClothingItem> currentList =
        clothingData[_selectedCategory] ?? [];
    _itemKeys.clear();
    for (var item in currentList) {
      _itemKeys[item.id] = GlobalKey();
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F8),
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                _buildCategorySelector(),
                Expanded(child: _buildCentralDisplayArea()),
                _buildItemList(currentList),
              ],
            ),
          ),
          // This widget handles the flying animation on top of the UI
          if (_currentAnimation != null) _buildFlyingItem(),
        ],
      ),
    );
  }

  Widget _buildCategorySelector() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: clothingData.keys.map((category) {
          final isSelected = category == _selectedCategory;
          return GestureDetector(
            onTap: () => _onCategorySelected(category),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF6A67E8) : Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  if (isSelected)
                    BoxShadow(
                      color: const Color(0xFF6A67E8).withOpacity(0.5),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                ],
              ),
              child: Text(
                category,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black54,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCentralDisplayArea() {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: AspectRatio(
        aspectRatio: 1.0,
        child: Stack(
          key: _centralAreaKey,
          alignment: Alignment.center,
          children: [
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: const Color(0xFF6A67E8),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF6A67E8).withOpacity(0.6),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: _selectedItems.isEmpty
                  ? Icon(Icons.person, color: Colors.grey.shade400, size: 70)
                  : Center(
                      child: Text(
                        'Generate\nOutfit ✨',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
            ),
            if (_selectedItems.isEmpty && _currentAnimation == null)
              // Icon(Icons.person, color: Colors.grey.shade400, size: 70)
              SizedBox.shrink()
            else
              ..._buildOrbitingItems(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildOrbitingItems() {
    final List<Widget> orbitingItems = [];
    final double radius = 130.0;
    final int count = _selectedItems.length;

    for (int i = 0; i < count; i++) {
      final double angle = (2 * pi * i) / count;
      final double x = radius * cos(angle);
      final double y = radius * sin(angle);
      final item = _selectedItems[i];

      bool isAnimatingItem = _currentAnimation?.item.id == item.id;

      orbitingItems.add(
        Transform.translate(
          offset: Offset(x, y),
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 200),
            opacity: isAnimatingItem ? 0.0 : 1.0, // Hide item while it's flying
            child: Container(
              width: 70,
              height: 70,
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.network(item.imageUrl, fit: BoxFit.contain),
              ),
            ),
          ),
        ),
      );
    }
    return orbitingItems;
  }

  // ##### WIDGET UPDATED HERE #####
  Widget _buildItemList(List<ClothingItem> items) {
    return Container(
      height: 140, // Adjusted height for circles
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          final isSelected = _selectedItems.any(
            (selected) => selected.id == item.id,
          );

          return TweenAnimationBuilder<double>(
            key: _itemKeys[item.id],
            tween: Tween(begin: 1.0, end: isSelected ? 0.95 : 1.0),
            duration: const Duration(milliseconds: 200),
            builder: (context, scale, child) {
              return Transform.scale(scale: scale, child: child);
            },
            child: GestureDetector(
              onTap: () => _onItemTapped(item),
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  // Main circular container for the item
                  Container(
                    width: 100,
                    height: 100,
                    // Make height equal to width for a circle
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle, // Use circle shape
                      border: isSelected
                          ? Border.all(color: Colors.green.shade400, width: 2)
                          : null,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: ClipOval(
                      // Clip the image to an oval (circle)
                      child: Padding(
                        padding: const EdgeInsets.all(5.0),
                        // Optional padding inside the circle
                        child: Image.network(
                          item.imageUrl,
                          fit: BoxFit.contain,
                          // Error builder for image loading issues
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.error, color: Colors.red);
                          },
                        ),
                      ),
                    ),
                  ),
                  // Checkmark icon for selected items
                  if (isSelected)
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.check,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFlyingItem() {
    return TweenAnimationBuilder<Rect?>(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOutCubic,
      tween: RectTween(
        begin: _currentAnimation!.startRect,
        end: _currentAnimation!.endRect,
      ),
      builder: (context, rect, child) {
        if (rect == null) return const SizedBox.shrink();
        return Positioned(
          top: rect.top,
          left: rect.left,
          width: rect.width,
          height: rect.height,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              // Animate border radius from circle to circle
              borderRadius: BorderRadius.circular(16),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                _currentAnimation!.item.imageUrl,
                fit: BoxFit.cover,
              ),
            ),
          ),
        );
      },
    );
  }
}

// A helper class to hold information for the animation
class AnimationInfo {
  final ClothingItem item;
  final Rect startRect;
  final Rect endRect;

  AnimationInfo({
    required this.item,
    required this.startRect,
    required this.endRect,
  });
}
