// lib/outfit_builder_screen.dart

import 'dart:math' show cos, pi, sin;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:wardrobe_flutter/core/data/models/wardrobe.item.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/outfit.generate.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/dot.background.painter.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/generate.outfit.overlay.dart';

@RoutePage()
class OutfitChooserScreen extends StatelessWidget {
  const OutfitChooserScreen({super.key, this.name});

  final String? name;

  @override
  Widget build(BuildContext context) {
    return OutfitGenerateViewModel.buildWithProvider(
      builder: (_, _) {
        return _Outfit();
      },
      name: name,
    );
  }
}

class _Outfit extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    OutfitGenerateViewModel model = OutfitGenerateViewModel.provide(context);

    return Stack(
      children: [
        Scaffold(
          backgroundColor: const Color(0xFFF0F0F8),

          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => AutoRouter.of(context).maybePop(),
            ),
            centerTitle: true,
            title: Text(
              'Style Generator',
              style: TextStyle(
                fontSize: 20.0,
                color: Color(0xFF3B2E2E),
                fontWeight: FontWeight.normal,
                fontFamily: 'PlaywriteUSTrad',
              ),
            ),
            iconTheme: IconThemeData(color: Colors.black87),
            actions: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: IconButton(
                  onPressed: () {
                    model.displayInfo();
                  },
                  icon: Icon(Icons.info_outlined),
                ),
              ),
            ],
          ),

          body: CustomPaint(
            painter: DotBackgroundPainter(),
            child: SafeArea(
              child: Stack(
                children: [
                  Column(
                    children: [
                      if (model.categories.isNotEmpty) _Category(),

                      if (model.clothingData.isNotEmpty)
                        Expanded(child: _CentralDisplayArea()),

                      if (model.clothingData.isNotEmpty) _WardrobeItem(),

                      const SizedBox(height: 64),
                    ],
                  ),

                  // Stick CreditSection to bottom
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: _CreditSection(),
                  ),

                  // This widget handles the flying animation on top of the UI
                  if (model.currentAnimation != null) _FlyingItem(),

                  /// --- Dimmed overlay with loader ---
                  // if (model.isCreatingOutfit)
                  //   Positioned.fill(
                  //     child: Container(
                  //       color: Colors.black.withValues(alpha: 0.5), // dim background
                  //       child: Center(child: InstantLottie()),
                  //     ),
                  //   ),
                ],
              ),
            ),
          ),
        ),

        if (model.isFirstTimeTutorial == false || model.isInfoVisible)
          GenerateOutfitInfoOverlay(
            onClose: () => model.updateIsFirstTimeTutorial(),
          ),
      ],
    );
  }
}

class InstantLottie extends StatefulWidget {
  const InstantLottie({super.key});

  @override
  State<InstantLottie> createState() => _InstantLottieState();
}

class _InstantLottieState extends State<InstantLottie>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: Center(
        child: Column(
          children: [
            Lottie.asset(
              'assets/lottie/outfit.json',
              fit: BoxFit.contain,
              repeat: true,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Generating...',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.normal,
                  fontSize: 15.0,
                  fontFamily: 'PlaywriteUSModern',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Category extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    OutfitGenerateViewModel model = OutfitGenerateViewModel.provide(context);

    return SizedBox(
      height: 72,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        primary: false,
        shrinkWrap: true,
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16.0),
        itemCount: model.clothingData.keys.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        // space between pills
        itemBuilder: (context, index) {
          final category = model.clothingData.keys.elementAt(index);
          final isSelected = category == model.selectedCategory;

          return GestureDetector(
            onTap: () => model.onCategorySelected(category, context),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFFFDBA74) // filled background
                    : Colors.transparent, // no fill
                borderRadius: BorderRadius.circular(30), // pill shape
                border: isSelected
                    ? null
                    : Border.all(
                        color: const Color(0xFF8D8181), // stroke color
                        width: 1.2,
                      ),
              ),
              alignment: Alignment.center,
              child: Center(
                child: Text(
                  model.categories.firstWhere((e) => e.id == category).name ??
                      '',
                  style: TextStyle(
                    color: isSelected
                        ? const Color(0xFF3B2E2E) // dark text when selected
                        : const Color(0xFF8D8181),
                    fontWeight: FontWeight.normal,
                    fontSize: 15.0,
                    fontFamily: 'PlaywriteUSModern',
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _CentralDisplayArea extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    OutfitGenerateViewModel model = OutfitGenerateViewModel.provide(context);

    final double centerSize = 160; // Central circle size
    final double orbitRadius = 180; // Orbit guide circle

    // ✅ Check if a top or bottom item exists
    bool hasEssential = model.getEssential();

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: AspectRatio(
        aspectRatio: 1.0,
        child: Stack(
          key: model.centralAreaKey,
          alignment: Alignment.center,
          children: [
            // Dotted orbit guide circle
            CustomPaint(
              size: Size(
                orbitRadius + (orbitRadius / 2),
                orbitRadius + (orbitRadius / 2),
              ),
              painter: DottedCirclePainter(
                color: Colors.grey.shade400,
                strokeWidth: 1.2,
                gap: 6,
              ),
            ),

            // ✅ Conditional display
            if (hasEssential) ...[
              // Central Generate Outfit button
              GestureDetector(
                onTap: () {
                  if (!model.isCreatingOutfit) model.generateOutfit(context);
                }, // your handler
                child: Container(
                  alignment: Alignment.center,
                  width: centerSize,
                  height: centerSize,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFDBA74),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xFFFDBA74),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),

                  child: model.isCreatingOutfit ? InstantLottie() : PulseText(),
                ),
              ),
            ] else ...[
              // ⚡ Animated "Pick items to begin!"
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.8, end: 1.2),
                duration: const Duration(seconds: 1),
                curve: Curves.easeInOut,
                builder: (context, scale, child) {
                  return Transform.scale(scale: scale, child: child);
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.touch_app,
                      color: Colors.grey.shade500,
                      size: 32,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Pick items to begin!",
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],

            // Dynamic orbiting items
            ..._buildOrbitingItems(model),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildOrbitingItems(OutfitGenerateViewModel model) {
    final List<Widget> orbitingItems = [];
    final double radius = 140.0;
    final int count = model.selectedItems.length;

    for (int i = 0; i < count; i++) {
      final double angle = (2 * pi * i) / count;
      final double x = radius * cos(angle);
      final double y = radius * sin(angle);
      final item = model.selectedItems[i];

      bool isAnimatingItem = model.currentAnimation?.item.id == item.id;

      orbitingItems.add(
        Transform.translate(
          offset: Offset(x, y),
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 200),
            opacity: isAnimatingItem ? 0.0 : 1.0,
            // Hide item while it's flying
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.network(
                      item.images?.thumb ?? '',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                // Close button with larger clickable area
                Positioned(
                  top: -10,
                  right: -10,
                  child: GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () {
                      model.removeItem(
                        item,
                      ); // implement removeItem in ViewModel
                    },
                    child: Container(
                      width: 28,
                      // larger hitbox
                      height: 28,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close,
                        size: 16, // small icon inside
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
    return orbitingItems;
  }
}

class _WardrobeItem extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    OutfitGenerateViewModel model = OutfitGenerateViewModel.provide(context);

    final items = model.clothingData[model.selectedCategory] ?? [];

    model.itemKeys.clear();
    for (Wardrobe item in items) {
      model.itemKeys[item.id!] = GlobalKey();
    }

    // Define border colors (cycle through or based on index)
    final List<Color> borderColors = [
      Colors.orange,
      Colors.blue,
      Colors.pink,
      Colors.green,
    ];

    return Container(
      height: 140,
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          final isSelected = model.selectedItems.any(
            (selected) => selected.id == item.id,
          );

          final borderColor = borderColors[index % borderColors.length];

          return TweenAnimationBuilder<double>(
            key: model.itemKeys[item.id],
            tween: Tween(begin: 1.0, end: isSelected ? 0.95 : 1.0),
            duration: const Duration(milliseconds: 200),
            builder: (context, scale, child) {
              return Transform.scale(scale: scale, child: child);
            },
            child: GestureDetector(
              onTap: () => model.onItemTapped(item, context),
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  // Circular container with colored border
                  Container(
                    width: 96,
                    height: 96,
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: borderColor,
                        width: 4, // Thicker border like in your screenshot
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.network(
                          item.images?.thumb ?? '',
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.error, color: Colors.red);
                          },
                        ),
                      ),
                    ),
                  ),

                  // ✅ Checkmark for selected items
                  if (isSelected)
                    Positioned(
                      top: 4,
                      right: 4,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.check_circle,
                          color: borderColor,
                          // ✅ Checkmark matches border color
                          size: 20,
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
}

class _FlyingItem extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    OutfitGenerateViewModel model = OutfitGenerateViewModel.provide(context);

    return TweenAnimationBuilder<Rect?>(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOutCubic,
      tween: RectTween(
        begin: model.currentAnimation!.startRect,
        end: model.currentAnimation!.endRect,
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
              color:
                  Colors.white, // Animate border radius from circle to circle
              borderRadius: BorderRadius.circular(16),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                model.currentAnimation?.item.images?.thumb ?? '',
                fit: BoxFit.cover,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _CreditSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    OutfitGenerateViewModel model = OutfitGenerateViewModel.provide(context);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 16.0),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.grey.shade300, width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.credit_card, color: Colors.pinkAccent, size: 18),
          SizedBox(width: 6),
          Text(
            "Credit Balance: ${model.user?.credits}",
            style: TextStyle(
              fontFamily: "PlaywriteUSModern",
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}

class PulseText extends StatefulWidget {
  const PulseText({super.key});

  @override
  State<PulseText> createState() => _PulseTextState();
}

class _PulseTextState extends State<PulseText> {
  bool _bigger = true;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(seconds: 1),
      curve: Curves.easeInOut,
      tween: Tween<double>(
        begin: 1.0,
        end: _bigger ? 1.1 : 1.0, // toggle between 1.0 and 1.1
      ),
      onEnd: () {
        setState(() {
          _bigger = !_bigger; // reverse animation each time
        });
      },
      builder: (context, scale, child) {
        return Transform.scale(scale: scale, child: child);
      },
      child: const Center(
        child: Text(
          'Generate\nOutfit',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: "PlaywriteUSModern",
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}
