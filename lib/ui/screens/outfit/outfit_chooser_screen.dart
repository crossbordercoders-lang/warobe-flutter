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
    final size = MediaQuery.of(context).size;

    return Stack(
      children: [
        Scaffold(
          backgroundColor: const Color(0xFFF0F0F8),
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
            title: Text(
              'Style Generator',
              style: TextStyle(
                fontSize: size.width * 0.05,
                // dynamic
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
                      if (model.categories.isNotEmpty) _Category(),
                      if (model.clothingData.isNotEmpty)
                        Expanded(child: _CentralDisplayArea()),
                      if (model.clothingData.isNotEmpty) _WardrobeItem(),
                      SizedBox(height: size.height * 0.08),
                    ],
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: _CreditSection(),
                  ),
                  if (model.currentAnimation != null) _FlyingItem(),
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
    final size = MediaQuery.of(context).size;
    final double centerSize = size.width * 0.35; // your proportional size

    return FadeTransition(
      opacity: _fade,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: centerSize,
              height: centerSize,
              child: Lottie.asset(
                'assets/lottie/outfit.json',
                fit: BoxFit.contain,
                repeat: true,
              ),
            ),
            // Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: Text(
            //     'Generating...',
            //     textAlign: TextAlign.center,
            //     style: TextStyle(
            //       color: Colors.black,
            //       fontWeight: FontWeight.normal,
            //       fontSize: size.width * 0.04,
            //       fontFamily: 'PlaywriteUSModern',
            //     ),
            //   ),
            // ),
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

class _CentralDisplayArea extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    OutfitGenerateViewModel model = OutfitGenerateViewModel.provide(context);
    final size = MediaQuery.of(context).size;

    final double centerSize = size.width * 0.35;
    final double orbitRadius = size.width * 0.45;

    bool hasEssential = model.getEssential();

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: AspectRatio(
        aspectRatio: 1.0,
        child: Stack(
          key: model.centralAreaKey,
          alignment: Alignment.center,
          children: [
            CustomPaint(
              size: Size(orbitRadius, orbitRadius),
              painter: DottedCirclePainter(
                color: Colors.grey.shade400,
                strokeWidth: 1.2,
                gap: 6,
              ),
            ),
            if (hasEssential)
              GestureDetector(
                onTap: () {
                  if (!model.isCreatingOutfit) model.generateOutfit(context);
                },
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
                  child: model.isCreatingOutfit
                      ? InstantLottie()
                      : const PulseText(),
                ),
              )
            else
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
                      size: size.width * 0.08,
                    ),
                    SizedBox(height: size.height * 0.008),
                    Text(
                      "Pick items to begin!",
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: size.width * 0.04,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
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
                    padding: EdgeInsets.all(size.width * 0.015),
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

                  Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.all(size.width * 0.01),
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
      Colors.orange,
      Colors.blue,
      Colors.purple,
      Colors.green,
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
                      color: Colors.white,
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
                        padding: EdgeInsets.all(size.width * 0.01),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.check_circle,
                          color: borderColor,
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

class PulseText extends StatefulWidget {
  const PulseText({super.key});

  @override
  State<PulseText> createState() => _PulseTextState();
}

class _PulseTextState extends State<PulseText> {
  bool _bigger = true;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return TweenAnimationBuilder<double>(
      duration: const Duration(seconds: 1),
      curve: Curves.easeInOut,
      tween: Tween<double>(begin: 1.0, end: _bigger ? 1.1 : 1.0),
      onEnd: () {
        setState(() {
          _bigger = !_bigger;
        });
      },
      builder: (context, scale, child) {
        return Transform.scale(scale: scale, child: child);
      },
      child: Center(
        child: Text(
          'Generate\nOutfit',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: "PlaywriteUSModern",
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: size.width * 0.045,
          ),
        ),
      ),
    );
  }
}
