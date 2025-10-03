// lib/outfit_builder_screen.dart

import 'dart:math' show cos, pi, sin;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/models/wardrobe.item.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/outfit.generate.viewmodel.dart';
import 'package:wardrobe_flutter/ui/screens/outfit/sub/saved.outfit.sheet.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/animate.oval.widget.dart';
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
    final size = MediaQuery.of(context).size;

    return Stack(
      children: [
        Scaffold(
          backgroundColor: const Color(0xFFF2EDEB),
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
            title: Text(
              'Style Generator',
              style: TextStyle(
                fontSize: size.width * 0.05,
                color: const Color(0xFF3B2E2E),
                fontWeight: FontWeight.normal,
                fontFamily: 'PlaywriteUSTrad',
              ),
            ),
            iconTheme: const IconThemeData(color: Colors.black87),
            actions: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: IconButton(
                  onPressed: () {
                    model.displayInfo();
                  },
                  icon: const Icon(Icons.info_outlined),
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
                      // if (model.categories.isNotEmpty) _Category(),
                      // if (model.clothingData.isNotEmpty)
                      //   Expanded(child: _CentralDisplayArea()),
                      // if (model.clothingData.isNotEmpty) _WardrobeItem(),
                      // SizedBox(height: size.height * 0.08),
                      if (model.categories.isNotEmpty) _Category(),
                      if (model.clothingData.isNotEmpty)
                        Expanded(child: _CentralDisplayArea()),
                      if (model.clothingData.isNotEmpty) _WardrobeItem(),
                      SizedBox(height: size.height * 0.02),
                      _CreditSection(),
                      SizedBox(height: size.height * 0.02),

                      /// NEW Saved Outfits Sheet
                      // SizedBox(height: size.height * 0.02),
                      // SizedBox(
                      //   height: size.height * 0.28, // Adjustable height
                      //   child: SavedOutfitsSheet(),
                      // ),
                    ],
                  ), // Align(
                  //   alignment: Alignment.bottomCenter,
                  //   child: _CreditSection(),
                  // ),
                  if (model.currentAnimation != null) _FlyingItem(),

                  // 👇 Add the bottom sheet
                  SavedOutfitsSheet(),
                ],
              ),
            ),
          ),
        ),

        if (!model.isFirstTimeTutorial || model.isInfoVisible)
          GenerateOutfitInfoOverlay(
            onClose: () => model.updateIsFirstTimeTutorial(),
          ),
      ],
    );
  }
}

class _Category extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    OutfitGenerateViewModel model = OutfitGenerateViewModel.provide(context);
    final size = MediaQuery.of(context).size;

    return SizedBox(
      height: size.height * 0.09,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(
          horizontal: size.width * 0.02,
          vertical: size.height * 0.015,
        ),
        itemCount: model.clothingData.keys.length,
        separatorBuilder: (_, _) => SizedBox(width: size.width * 0.02),
        itemBuilder: (context, index) {
          final category = model.clothingData.keys.elementAt(index);
          final isSelected = category == model.selectedCategory;

          return GestureDetector(
            onTap: () => model.onCategorySelected(category, context),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.06,
                vertical: size.height * 0.01,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFFFDBA74)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(30),
                border: isSelected
                    ? null
                    : Border.all(color: const Color(0xFF8D8181), width: 1.2),
              ),
              alignment: Alignment.center,
              child: Text(
                model.categories.firstWhere((e) => e.id == category).name ?? '',
                style: TextStyle(
                  color: isSelected
                      ? const Color(0xFF3B2E2E)
                      : const Color(0xFF8D8181),
                  fontWeight: FontWeight.normal,
                  fontSize: size.width * 0.04,
                  fontFamily: 'PlaywriteUSModern',
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _CentralDisplayArea extends StatefulWidget {
  @override
  State<_CentralDisplayArea> createState() => _CentralDisplayAreaState();
}

class _CentralDisplayAreaState extends State<_CentralDisplayArea>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _dotsController;
  late Animation<double> _animation1;
  late Animation<double> _animation2;
  late Animation<double> _animation3;

  bool shouldAnimate = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat(); // infinite rotation
    _dotsController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat();
    _animation1 = Tween<double>(begin: 0, end: -8).animate(
      CurvedAnimation(
        parent: _dotsController,
        curve: const Interval(0.0, 0.3, curve: Curves.easeOut),
      ),
    );
    _animation2 = Tween<double>(begin: 0, end: -8).animate(
      CurvedAnimation(
        parent: _dotsController,
        curve: const Interval(0.2, 0.6, curve: Curves.easeOut),
      ),
    );
    _animation3 = Tween<double>(begin: 0, end: -8).animate(
      CurvedAnimation(
        parent: _dotsController,
        curve: const Interval(0.4, 1.0, curve: Curves.easeOut),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _dotsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    OutfitGenerateViewModel model = OutfitGenerateViewModel.provide(
      context,
      listen: true,
    );
    final size = MediaQuery.of(context).size;

    final double centerSize = size.width * 0.35;
    // final double orbitRadius = size.width * 0.75;

    bool hasEssential = model.getEssential();

    setState(() {
      shouldAnimate = model.selectedItems.isNotEmpty;
    });

    return Padding(
      padding: const EdgeInsets.all(16.0),

      child: AspectRatio(
        aspectRatio: 1.0,
        child: Stack(
          key: model.centralAreaKey,
          alignment: Alignment.center,
          children: [
            AnimatedDashedHalfOval(isTop: true, shouldAnimate: shouldAnimate),

            AnimatedDashedHalfOval(isTop: false, shouldAnimate: shouldAnimate),

            GestureDetector(
              onTap: hasEssential
                  ? () {
                      if (!model.isCreatingOutfit) {
                        model.generateOutfit(context);
                      }
                    }
                  : null,
              child: Container(
                alignment: Alignment.center,
                width: centerSize,
                height: centerSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Color(0xFFF5C587), Color(0xFFF5C587)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.yellow.withValues(alpha: 0.6),
                      blurRadius: 30,
                      spreadRadius: 8,
                    ),
                  ],
                ),
                child: model.isCreatingOutfit
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(3, (index) {
                              return AnimatedBuilder(
                                animation: index == 0
                                    ? _animation1
                                    : index == 1
                                    ? _animation2
                                    : _animation3,
                                builder: (context, child) {
                                  return Transform.translate(
                                    offset: Offset(
                                      0,
                                      index == 0
                                          ? _animation1.value
                                          : index == 1
                                          ? _animation2.value
                                          : _animation3.value,
                                    ),
                                    child: child,
                                  );
                                },
                                child: Container(
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                  ),
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: Colors.black,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              );
                            }),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Generating...",
                            style: TextStyle(
                              fontFamily: "PlaywriteUSModern",
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: size.width * 0.035,
                            ),
                          ),
                        ],
                      )
                    : Center(
                        child: Text(
                          hasEssential ? "Generate\nOutfit" : "Add\nItems",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: "PlaywriteUSModern",
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                            fontSize: size.width * 0.045,
                          ),
                        ),
                      ),
              ),
            ),
            ..._buildOrbitingItems(model, size),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildOrbitingItems(OutfitGenerateViewModel model, Size size) {
    final List<Widget> orbitingItems = [];
    final double radius = size.width * 0.38;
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
            child: InkWell(
              onTap: () => model.removeItem(item),
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  Container(
                    width: size.width * 0.16,
                    height: size.width * 0.16,
                    decoration: BoxDecoration(
                      color: Color(0xFFD9CFCF),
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
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter,
                      ),
                    ),
                  ),

                  Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.remove_circle,
                        color: Colors.pink,
                        size: size.width * 0.04,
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
    return orbitingItems;
  }
}

class _WardrobeItem extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    OutfitGenerateViewModel model = OutfitGenerateViewModel.provide(context);
    final size = MediaQuery.of(context).size;

    final items = model.clothingData[model.selectedCategory] ?? [];

    model.itemKeys.clear();
    for (Wardrobe item in items) {
      model.itemKeys[item.id!] = GlobalKey();
    }

    final List<Color> borderColors = [
      Colors.transparent,
      Colors.transparent,
      Colors.transparent,
      Colors.transparent,
    ];

    return Container(
      height: size.height * 0.18,
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: size.width * 0.02),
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
                  Container(
                    width: size.width * 0.24,
                    height: size.width * 0.24,
                    margin: EdgeInsets.symmetric(horizontal: size.width * 0.02),
                    decoration: BoxDecoration(
                      color: Color(0xFFD9CFCF),
                      shape: BoxShape.circle,
                      border: Border.all(color: borderColor, width: 4),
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
                        padding: EdgeInsets.all(size.width * 0.02),
                        child: Image.network(
                          item.images?.original ?? '',
                          fit: BoxFit.contain,
                          errorBuilder: (_, _, _) =>
                              const Icon(Icons.error, color: Colors.grey),
                        ),
                      ),
                    ),
                  ),

                  if (isSelected)
                    Positioned(
                      top: 12,
                      right: 12,
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.check_circle,
                          color: Colors.green,
                          size: size.width * 0.05,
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
              color: Colors.white,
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
    final size = MediaQuery.of(context).size;

    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(
        left: size.width * 0.04,
        right: size.width * 0.04,
        bottom: size.height * 0.02,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: size.width * 0.04,
        vertical: size.height * 0.015,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.grey.shade300, width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.credit_card,
            color: Colors.pinkAccent,
            size: size.width * 0.05,
          ),
          SizedBox(width: size.width * 0.02),
          Text(
            "Credit Balance: ${model.user?.credits}",
            style: TextStyle(
              fontFamily: "PlaywriteUSModern",
              fontSize: size.width * 0.04,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
