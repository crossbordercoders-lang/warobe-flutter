// lib/outfit_builder_screen.dart

import 'dart:async';
import 'dart:math' show cos, pi, sin;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/models/wardrobe.item.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/outfit.generate.viewmodel.dart';
import 'package:wardrobe_flutter/ui/screens/outfit/sub/saved.outfit.sheet.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/animate.oval.widget.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/loader.dart';

@RoutePage()
class OutfitChooserScreen extends StatelessWidget {
  const OutfitChooserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return OutfitGenerateViewModel.buildWithProvider(
      builder: (_, _) {
        return _Outfit();
      },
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
            backgroundColor: const Color(0xFFF2EDEB),
            elevation: 0,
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
              IconButton(
                onPressed: () {
                  model.displayTutorial(context);
                },
                icon: const Icon(Icons.info_outlined),
              ),
              IconButton(
                onPressed: () {
                  model.navigateSlider(context);
                },
                icon: const Icon(Icons.swap_vert_outlined),
              ),
            ],
          ),
          body: SafeArea(
            child: model.isBlocked
                ? Center(child: Loader())
                : LayoutBuilder(
                    builder: (context, constraints) {
                      final maxHeight = constraints.maxHeight;

                      return Stack(
                        children: [
                          Column(
                            children: [
                              SizedBox(height: maxHeight * 0.005),

                              if (model.categories.isNotEmpty)
                                SizedBox(
                                  key: model.keyCategories,
                                  height: maxHeight * 0.05,
                                  child: _Category(),
                                ),

                              SizedBox(height: maxHeight * 0.005),

                              if (model.selectedOccasions.isNotEmpty)
                                Container(
                                  height: maxHeight * 0.0475,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 16.0,
                                  ),
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    "Choose your outfit style *",
                                    style: TextStyle(
                                      fontFamily: "PlaywriteUSModern",
                                      fontSize: size.width * 0.03,
                                      color: Colors.black87,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),

                              if (model.selectedOccasions.isNotEmpty)
                                SizedBox(
                                  key: model.keySuggestions,
                                  height: maxHeight * 0.05,
                                  child: _Suggestions(),
                                ),

                              SizedBox(height: maxHeight * 0.005),

                              if (model.clothingData.isNotEmpty)
                                SizedBox(
                                  height: maxHeight * 0.55,
                                  child: CentralDisplayArea(
                                    shouldAnimate:
                                        model.selectedItems.isNotEmpty,
                                    imageSize: maxHeight * 0.0725,
                                  ),
                                ),

                              SizedBox(height: maxHeight * 0.005),

                              if (model.clothingData.isNotEmpty)
                                SizedBox(
                                  key: model.keyWardrobe,
                                  height: maxHeight * 0.08,
                                  child: _WardrobeItem(),
                                ),

                              // SizedBox(height: maxHeight * 0.005),
                              SizedBox(
                                key: model.keyCredits,
                                height: maxHeight * 0.0975,
                                child: CreditsAndGenerateSection(),
                                // child: Center(
                                //   child: Text(
                                //     "Credit Balance: ${model.user?.credits}",
                                //     style: TextStyle(
                                //       fontFamily: "PlaywriteUSModern",
                                //       fontSize: size.width * 0.03,
                                //       color: Colors.black87,
                                //       fontWeight: FontWeight.bold,
                                //     ),
                                //   ),
                                // ),
                              ),

                              SizedBox(height: maxHeight * 0.005),

                              // space for saved outfits sheet
                              SizedBox(
                                key: model.keySaveOutfits,
                                width: constraints.maxWidth,
                                height: maxHeight * 0.1,
                              ),
                            ],
                          ),

                          // Align(
                          if (model.currentAnimation != null) _FlyingItem(),

                          // 👇 Add the bottom sheet
                          SavedOutfitsSheet(visibleHeight: maxHeight),
                        ],
                      );
                    },
                  ),
          ),
        ),

        // if (!model.isFirstTimeTutorial || model.isInfoVisible)
        //   GenerateOutfitInfoOverlay(
        //     onClose: () => model.updateIsFirstTimeTutorial(),
        //   ),
      ],
    );
  }
}

class _Category extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    OutfitGenerateViewModel model = OutfitGenerateViewModel.provide(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        double fontSize = constraints.maxWidth <= 360
            ? 11
            : constraints.maxWidth * 0.035; // smaller text
        double horizontalPadding = constraints.maxWidth <= 360
            ? 10
            : constraints.maxWidth * 0.045;
        double verticalPadding = constraints.maxHeight * 0.006;

        return SizedBox(
          height: constraints.maxHeight,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: verticalPadding,
            ),
            itemCount: model.clothingData.keys.length,
            separatorBuilder: (_, _) =>
                SizedBox(width: constraints.maxWidth * 0.02),
            itemBuilder: (context, index) {
              final category = model.clothingData.keys.elementAt(index);
              final isSelected = category == model.selectedCategory;

              final colorCode = model.categories
                  .firstWhere((e) => e.id == category)
                  .colorCode;

              return GestureDetector(
                onTap: () => model.onCategorySelected(category, context),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding,
                    vertical: verticalPadding,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? colorCode != null
                              // ? colorFromHex(colorCode)
                              ? const Color(0xFFFDBA74)
                              : const Color(0xFFFDBA74)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(24),
                    border: isSelected
                        ? null
                        : Border.all(
                            color: const Color(0xFF8D8181),
                            width: 1.0,
                          ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    model.categories.firstWhere((e) => e.id == category).name ??
                        '',
                    style: TextStyle(
                      color: isSelected
                          ? const Color(0xFF3B2E2E)
                          : const Color(0xFF8D8181),
                      fontWeight: FontWeight.w500,
                      fontSize: fontSize,
                      fontFamily: 'PlaywriteUSModern',
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Color colorFromHex(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) {
      buffer.write('ff'); // add alpha if missing
    }
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }
}

class _Suggestions extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    OutfitGenerateViewModel model = OutfitGenerateViewModel.provide(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        double fontSize = constraints.maxWidth <= 360
            ? 11
            : constraints.maxWidth * 0.035; // smaller text
        double horizontalPadding = constraints.maxWidth <= 360
            ? 10
            : constraints.maxWidth * 0.045;
        double verticalPadding = constraints.maxHeight * 0.006;

        return SizedBox(
          height: constraints.maxHeight,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: verticalPadding,
            ),
            itemCount: model.selectedOccasions.length,
            separatorBuilder: (_, _) =>
                SizedBox(width: constraints.maxWidth * 0.02),
            itemBuilder: (context, index) {
              final occasion = model.selectedOccasions[index];
              final isSelected = model.selectedSuggestion?.id == occasion.id;

              return GestureDetector(
                onTap: () {
                  model.updateSuggestion(occasion);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding,
                    vertical: verticalPadding,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? colorFromHex(occasion.colorCode!)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(24),
                    border: isSelected
                        ? null
                        : Border.all(color: Color(0xFF8D8181), width: 1.0),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    occasion.name ?? '',
                    style: TextStyle(
                      color: isSelected
                          ? const Color(0xFF3B2E2E)
                          : const Color(0xFF8D8181),
                      fontWeight: FontWeight.w500,
                      fontSize: fontSize,
                      fontFamily: 'PlaywriteUSModern',
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Color colorFromHex(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) {
      buffer.write('ff'); // add alpha if missing
    }
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }
}

class CentralDisplayArea extends StatelessWidget {
  const CentralDisplayArea({
    super.key,
    required this.shouldAnimate,
    required this.imageSize,
  });

  final bool shouldAnimate;
  final double imageSize;

  @override
  Widget build(BuildContext context) {
    OutfitGenerateViewModel model = OutfitGenerateViewModel.provide(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.maxWidth > constraints.maxHeight
            ? constraints.maxHeight
            : constraints.maxWidth;

        final double centerSize = size * 0.35; // smaller button
        final double orbitRadius = size * 0.4; // outer orbit radius

        bool hasEssential = model.getEssential();

        return Center(
          key: model.keyCentralDisplay,
          child: Stack(
            key: model.centralAreaKey,
            alignment: Alignment.center,
            children: [
              AnimatedDashedHalfOval(isTop: true, shouldAnimate: shouldAnimate),
              AnimatedDashedHalfOval(
                isTop: false,
                shouldAnimate: shouldAnimate,
              ),

              GenerateButton(
                hasEssential: hasEssential,
                isCreatingOutfit: model.isCreatingOutfit,
                onTap: () {
                  model.generateOutfit(context);
                },
                size: centerSize,
              ),

              // Orbiting Items
              ..._buildOrbitingItems(model, imageSize, orbitRadius),
            ],
          ),
        );
      },
    );
  }

  List<Widget> _buildOrbitingItems(
    OutfitGenerateViewModel model,
    double size,
    double radius,
  ) {
    final List<Widget> orbitingItems = [];
    final int count = model.selectedItems.length;

    final double xRadius = radius; // width of oval
    final double yRadius = radius * 0.8; // height of oval

    for (int i = 0; i < count; i++) {
      final double angle = (2 * pi * i) / count;
      final double x = xRadius * cos(angle);
      final double y = yRadius * sin(angle);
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
                    width: size,
                    height: size,
                    decoration: BoxDecoration(
                      color: Color(0xFFD9CFCF),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.transparent, width: 1),
                    ),
                    child: ClipOval(
                      clipBehavior: Clip.antiAlias,
                      child: Image.network(
                        item.images?.original ?? '',
                        fit: BoxFit.contain,
                        errorBuilder: (_, _, _) =>
                            const Icon(Icons.error, color: Colors.grey),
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
                        color: Colors.red,
                        size: size * 0.3,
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
    final items = model.clothingData[model.selectedCategory] ?? [];

    model.itemKeys.clear();
    for (Wardrobe item in items) {
      model.itemKeys[item.id!] = GlobalKey();
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        return ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 8.0),
          itemCount: items.length,
          separatorBuilder: (context, index) => SizedBox(width: 8.0),
          itemBuilder: (context, index) {
            final item = items[index];
            final isSelected = model.selectedItems.any(
              (selected) => selected.id == item.id,
            );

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
                      width: constraints.maxHeight,
                      height: constraints.maxHeight,
                      decoration: BoxDecoration(
                        color: Color(0xFFD9CFCF),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: item.usedInOutfit == true
                              ? Color(0xFFE18F5A)
                              : Colors.transparent,
                          width: item.usedInOutfit == true ? 2 : 0,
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
                        clipBehavior: Clip.antiAlias,
                        child: Padding(
                          padding: EdgeInsets.all(constraints.minWidth * 0.02),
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
                        top: 0,
                        right: 0,
                        child: Container(
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.check_circle,
                            color: Colors.green,
                            size: constraints.maxHeight * 0.3,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        );
      },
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

class GenerateButton extends StatelessWidget {
  final bool hasEssential;
  final bool isCreatingOutfit;
  final VoidCallback? onTap;
  final double size;

  const GenerateButton({
    super.key,
    required this.hasEssential,
    required this.isCreatingOutfit,
    required this.onTap,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: hasEssential ? onTap : null,
      child: Container(
        alignment: Alignment.center,
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            colors: [Color(0xFFF5C587), Color(0xFFF5C587)],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.yellow.withValues(alpha: 0.5),
              blurRadius: 20,
              spreadRadius: 6,
            ),
          ],
        ),
        child: isCreatingOutfit
            ? GeneratingAnimation(size: size)
            : GenerateText(hasEssential: hasEssential, size: size),
      ),
    );
  }
}

class GeneratingAnimation extends StatefulWidget {
  final double size;

  const GeneratingAnimation({super.key, required this.size});

  @override
  State<GeneratingAnimation> createState() => _GeneratingAnimationState();
}

class _GeneratingAnimationState extends State<GeneratingAnimation>
    with TickerProviderStateMixin {
  late AnimationController _dotsController;
  late Animation<double> _animation1;
  late Animation<double> _animation2;
  late Animation<double> _animation3;

  final List<String> messages = [
    "Analyzing\ninputs…",
    "Generating\noutfit…",
    "Preparing\noutput…",
  ];

  int currentIndex = 0;
  Timer? _timer;

  @override
  void initState() {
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
    // Change message every 20 seconds
    _timer = Timer.periodic(const Duration(seconds: 20), (timer) {
      if (currentIndex < messages.length - 1) {
        setState(() {
          currentIndex++;
        });
      } else {
        _timer?.cancel(); // Stop after last message (60s total)
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    _dotsController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(3, (index) {
            final anim = [_animation1, _animation2, _animation3][index];
            return AnimatedBuilder(
              animation: anim,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, anim.value),
                  child: child,
                );
              },
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: 7,
                height: 7,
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
          messages[currentIndex],
          key: ValueKey<String>(messages[currentIndex]),
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: "PlaywriteUSModern",
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: widget.size * 0.1, // adjust relative to button size
          ),
        ),
      ],
    );
  }
}

class GenerateText extends StatelessWidget {
  final bool hasEssential;
  final double size;

  const GenerateText({
    super.key,
    required this.hasEssential,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      hasEssential ? "Generate\nOutfit" : "Add\nItems",
      textAlign: TextAlign.center,
      style: TextStyle(
        fontFamily: "PlaywriteUSModern",
        color: Colors.black,
        fontWeight: FontWeight.w600,
        fontSize: size * 0.105, // adjust relative to button size
      ),
    );
  }
}

class CreditsAndGenerateSection extends StatelessWidget {
  const CreditsAndGenerateSection({super.key});

  @override
  Widget build(BuildContext context) {
    final model = OutfitGenerateViewModel.provide(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        return SizedBox(
          height: constraints.maxHeight,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 1,
                  child: Align(
                    alignment: Alignment.center,
                    child: _buildCreditsSection(
                      model,
                      constraints.maxWidth,
                      () {
                        model.navigateToCredits(context);
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCreditsSection(
    OutfitGenerateViewModel model,
    double maxWidth,
    GestureTapCallback? onTap,
  ) {
    final hasCredits = (model.user?.credits ?? 0) > 0;

    if (hasCredits) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(50),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFFC107).withValues(alpha: 0.4),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('💰', style: TextStyle(fontSize: maxWidth * 0.04)),
            const SizedBox(width: 8),
            Text(
              '${model.user?.credits} Credits',
              style: TextStyle(
                fontSize: maxWidth * 0.035,
                color: Colors.black87,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      );
    } else {
      return InkWell(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFF5C587), Color(0xFFF5C587)],
            ),
            borderRadius: BorderRadius.circular(50),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFFC107).withValues(alpha: 0.4),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.add_circle_outline,
                color: Colors.black,
                size: 22,
              ),
              const SizedBox(width: 8),
              Text(
                'Buy Credits',
                style: TextStyle(
                  fontSize: maxWidth * 0.035,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      );
    }
  }
}
