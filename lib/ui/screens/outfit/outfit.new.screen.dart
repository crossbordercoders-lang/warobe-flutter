// lib/outfit_builder_screen.dart

import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:wardrobe_flutter/core/data/models/wardrobe.item.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/outfit.generate.new.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/loader.dart';

@RoutePage()
class OutfitNewScreen extends StatelessWidget {
  const OutfitNewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return OutfitGenerateNewViewModel.buildWithProvider(
      builder: (_, _) {
        return _Outfit();
      },
    );
  }
}

class _Outfit extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    OutfitGenerateNewViewModel model = OutfitGenerateNewViewModel.provide(
      context,
    );
    final size = MediaQuery.of(context).size;

    return Stack(
      children: [
        Container(
          width: size.width,
          height: size.height * 0.2,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFF5C587), Color(0x33F5C587)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
        Scaffold(
          backgroundColor: Color(0x80E7E5E4),
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Text(
              'Style Generator',
              style: TextStyle(
                fontSize: size.width * 0.06,
                color: const Color(0xFF3B2E2E),
                fontWeight: FontWeight.normal,
                fontFamily: 'Sulphur',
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
                  model.navigateChooser(context);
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
                      final maxWidth = constraints.maxWidth;

                      return Stack(
                        children: [
                          Column(
                            children: [
                              SizedBox(
                                height: maxHeight * 0.68,
                                child: Row(
                                  children: [
                                    SizedBox(
                                      key: model.keyCategories,
                                      width: maxWidth * 0.2,
                                      child: _Category(),
                                    ),

                                    if (model.clothingData.isNotEmpty)
                                      SizedBox(
                                        width: maxWidth * 0.8,
                                        child: CentralDisplayArea(
                                          shouldAnimate:
                                              model.selectedItems.isNotEmpty,
                                        ),
                                      ),
                                  ],
                                ),
                              ),

                              SizedBox(height: maxHeight * 0.02),

                              if (model.clothingData.isNotEmpty)
                                SizedBox(
                                  key: model.keyWardrobe,
                                  height: maxHeight * 0.13,
                                  child: _WardrobeItem(),
                                ),

                              SizedBox(height: maxHeight * 0.02),

                              if (model.selectedOccasions.isNotEmpty)
                                SizedBox(
                                  key: model.keySuggestions,
                                  height: maxHeight * 0.05,
                                  child: _Suggestions(),
                                ),

                              SizedBox(
                                key: model.keyCredits,
                                height: maxHeight * 0.1,
                                child: CreditsAndSavedOutfitSection(),
                              ),

                              // SizedBox(height: maxHeight * 0.005),
                              //
                              // if (model.categories.isNotEmpty)
                              //   SizedBox(
                              //     key: model.keyCategories,
                              //     height: maxHeight * 0.05,
                              //     child: _Category(),
                              //   ),
                              //
                              // SizedBox(height: maxHeight * 0.0175),
                              //
                              // if (model.clothingData.isNotEmpty)
                              //   SizedBox(
                              //     key: model.keyWardrobe,
                              //     height: maxHeight * 0.08,
                              //     child: _WardrobeItem(),
                              //   ),
                              //
                              // SizedBox(height: maxHeight * 0.005),
                              //
                              // if (model.clothingData.isNotEmpty)
                              //   SizedBox(
                              //     height: maxHeight * 0.55,
                              //     child: CentralDisplayArea(
                              //       shouldAnimate:
                              //           model.selectedItems.isNotEmpty,
                              //     ),
                              //   ),
                              //
                              // SizedBox(height: maxHeight * 0.0175),
                              //
                              // if (model.selectedOccasions.isNotEmpty)
                              //   SizedBox(
                              //     key: model.keySuggestions,
                              //     height: maxHeight * 0.05,
                              //     child: _Suggestions(),
                              //   ),
                              //
                              // SizedBox(
                              //   key: model.keyCredits,
                              //   height: maxHeight * 0.12,
                              //   child: CreditsAndSavedOutfitSection(),
                              // ),
                              //
                              // SizedBox(height: maxHeight * 0.005),
                              //
                              // // space for saved outfits sheet
                              // SizedBox(
                              //   key: model.keySaveOutfits,
                              //   width: constraints.maxWidth,
                              //   height: maxHeight * 0.1,
                              // ),
                            ],
                          ),

                          // Align(
                          if (model.currentAnimation != null) _FlyingItem(),
                        ],
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }
}

class _Category extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    OutfitGenerateNewViewModel model = OutfitGenerateNewViewModel.provide(
      context,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        double iconSize = constraints.maxWidth * 0.2;
        double fontSize = constraints.maxWidth * 0.125;

        return SizedBox(
          height: constraints.maxHeight,
          child: ListView.separated(
            scrollDirection: Axis.vertical,
            physics: const BouncingScrollPhysics(),
            itemCount: model.clothingData.keys.length,
            separatorBuilder: (_, _) =>
                SizedBox(height: constraints.maxHeight * 0.03),
            itemBuilder: (context, index) {
              final category = model.clothingData.keys.elementAt(index);
              final cat = model.categories.firstWhere((e) => e.id == category);
              final isSelected = category == model.selectedCategory;

              return GestureDetector(
                onTap: () => model.onCategorySelected(category, context),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: constraints.maxWidth * 0.8,
                  height: constraints.maxWidth * 0.8,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected
                        ? const Color(0xFFFDBA74)
                        : const Color(0x33FFFFFF),
                    border: Border.all(color: Color(0x4DFFFFFF), width: 1.0),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.checkroom,
                        size: iconSize,
                        color: isSelected
                            ? const Color(0xFF292524)
                            : const Color(0xFF44403C),
                      ),
                      const SizedBox(height: 2),
                      FittedBox(
                        child: Text(
                          cat.name ?? '',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: fontSize,
                            fontWeight: FontWeight.w500,
                            color: isSelected
                                ? const Color(0xFF292524)
                                : const Color(0xFF44403C),
                            fontFamily: 'PlaywriteUSModern',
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
    OutfitGenerateNewViewModel model = OutfitGenerateNewViewModel.provide(
      context,
    );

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

// class CentralDisplayArea extends StatefulWidget {
//   const CentralDisplayArea({super.key, required this.shouldAnimate});
//
//   final bool shouldAnimate;
//
//   @override
//   State<CentralDisplayArea> createState() => _CentralDisplayAreaState();
// }
//
// class _CentralDisplayAreaState extends State<CentralDisplayArea>
//     with SingleTickerProviderStateMixin {
//   late PageController _pageController;
//   int _currentPage = 0;
//   int _previousItemCount = 0;
//
//   @override
//   void initState() {
//     super.initState();
//     _pageController = PageController(
//       viewportFraction: 0.65,
//       initialPage: _currentPage,
//     );
//   }
//
//   @override
//   void dispose() {
//     _pageController.dispose();
//     super.dispose();
//   }
//
//   @override
//   void didUpdateWidget(covariant CentralDisplayArea oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       setState(() {});
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     OutfitGenerateNewViewModel model = OutfitGenerateNewViewModel.provide(
//       context,
//     );
//
//     // Navigate to new item when added
//     if (model.selectedItems.length > _previousItemCount) {
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         if (_pageController.hasClients) {
//           _pageController.animateToPage(
//             model.selectedItems.length - 1,
//             duration: const Duration(milliseconds: 300),
//             curve: Curves.easeInOut,
//           );
//         }
//       });
//     }
//     _previousItemCount = model.selectedItems.length;
//
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         return Center(
//           key: model.keyCentralDisplay,
//           child: Stack(
//             key: model.centralAreaKey,
//             alignment: Alignment.center,
//             children: [
//               // Empty State Card
//               if (model.selectedItems.isEmpty)
//                 _buildEmptyStateCard(
//                   constraints.maxWidth * 0.75,
//                   constraints.maxHeight * 0.9,
//                 ),
//
//               // Card PageView
//               if (model.selectedItems.isNotEmpty)
//                 _buildCardPageView(
//                   model,
//                   constraints.maxWidth * 0.75,
//                   constraints.maxHeight * 0.9,
//                 ),
//
//               // Page Indicator
//               if (model.selectedItems.length > 1)
//                 Positioned(
//                   bottom: 20,
//                   child: _buildPageIndicator(model.selectedItems.length),
//                 ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _buildCardPageView(
//     OutfitGenerateNewViewModel model,
//     double cardWidth,
//     double cardHeight,
//   ) {
//     return SizedBox(
//       height: cardHeight,
//       child: PageView.builder(
//         controller: _pageController,
//         itemCount: model.selectedItems.length,
//         onPageChanged: (index) {
//           setState(() {
//             _currentPage = index;
//           });
//         },
//         itemBuilder: (context, index) {
//           final item = model.selectedItems[index];
//           bool isAnimatingItem = model.currentAnimation?.item.id == item.id;
//
//           return AnimatedBuilder(
//             animation: _pageController,
//             builder: (context, child) {
//               double currentPageValue = 0;
//               if (_pageController.position.haveDimensions) {
//                 currentPageValue =
//                     _pageController.page ??
//                     _pageController.initialPage.toDouble();
//               } else {
//                 currentPageValue = _currentPage.toDouble();
//               }
//
//               // How far this card is from the current page (0 = center)
//               final distance = (index - currentPageValue).abs();
//
//               // Scale down side cards
//               final scale = (1 - (distance * 0.2)).clamp(0.85, 1.0);
//
//               // Lift center card a bit higher
//               final verticalOffset = distance * 20;
//
//               // Reduce opacity for side cards
//               final opacity = (1 - (distance * 0.3)).clamp(0.6, 1.0);
//
//               return Center(
//                 child: Transform.translate(
//                   offset: Offset(0, verticalOffset),
//                   child: Transform.scale(
//                     scale: scale,
//                     child: AnimatedOpacity(
//                       duration: const Duration(milliseconds: 200),
//                       opacity: isAnimatingItem ? 0.0 : opacity,
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 8.0,
//                           vertical: 16.0,
//                         ),
//                         child: Container(
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(20),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black.withValues(
//                                   alpha: distance < 0.1 ? 0.25 : 0.08,
//                                 ),
//                                 blurRadius: distance < 0.1 ? 18 : 6,
//                                 offset: const Offset(0, 6),
//                               ),
//                             ],
//                           ),
//                           child: Stack(
//                             children: [
//                               // Image
//                               ClipRRect(
//                                 borderRadius: BorderRadius.circular(20),
//                                 child: SizedBox(
//                                   width: double.infinity,
//                                   height: double.infinity,
//                                   child: Image.network(
//                                     item.images?.original ?? '',
//                                     fit: BoxFit.cover,
//                                     errorBuilder: (_, _, _) => Container(
//                                       color: const Color(0xFFF5F5F5),
//                                       child: const Center(
//                                         child: Icon(
//                                           Icons.error_outline,
//                                           color: Colors.grey,
//                                           size: 48,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//
//                               // Close button
//                               Positioned(
//                                 top: 12,
//                                 right: 12,
//                                 child: InkWell(
//                                   onTap: () => model.removeItem(item),
//                                   child: Container(
//                                     padding: const EdgeInsets.all(6),
//                                     decoration: BoxDecoration(
//                                       color: Colors.white,
//                                       shape: BoxShape.circle,
//                                       boxShadow: [
//                                         BoxShadow(
//                                           color: Colors.black.withValues(
//                                             alpha: 0.2,
//                                           ),
//                                           blurRadius: 8,
//                                           offset: const Offset(0, 2),
//                                         ),
//                                       ],
//                                     ),
//                                     child: const Icon(
//                                       Icons.close,
//                                       color: Colors.red,
//                                       size: 20,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildPageIndicator(int itemCount) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//       decoration: BoxDecoration(
//         color: Colors.black.withValues(alpha: 0.6),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text(
//             '${_currentPage + 1} / $itemCount',
//             style: const TextStyle(
//               color: Colors.white,
//               fontSize: 14,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildEmptyStateCard(double cardWidth, double cardHeight) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 20.0),
//       child: Container(
//         width: cardWidth,
//         height: cardHeight,
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(20),
//           border: Border.all(color: Colors.grey.shade300, width: 2),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withValues(alpha: 0.05),
//               blurRadius: 10,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Container(
//               padding: const EdgeInsets.all(24),
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade100,
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(
//                 Icons.add_photo_alternate_outlined,
//                 size: 64,
//                 color: Colors.grey.shade400,
//               ),
//             ),
//             const SizedBox(height: 24),
//             Text(
//               'No Items Added',
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.grey.shade700,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 40),
//               child: Text(
//                 'Tap on items below to add them\nto your outfit creation',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontSize: 14,
//                   color: Colors.grey.shade500,
//                   height: 1.5,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class _WardrobeItem extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    OutfitGenerateNewViewModel model = OutfitGenerateNewViewModel.provide(
      context,
    );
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
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected
                              ? Color(0xFFF5C587)
                              : Colors.transparent,
                          width: isSelected ? 2 : 0,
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
    OutfitGenerateNewViewModel model = OutfitGenerateNewViewModel.provide(
      context,
    );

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
              color: Color(0xFFD9CFCF),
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
            color: Color(0xFF1C1917),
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
        color: Color(0xFF1C1917),
        fontWeight: FontWeight.w600,
        fontSize: size * 0.105, // adjust relative to button size
      ),
    );
  }
}

class CreditsAndSavedOutfitSection extends StatelessWidget {
  const CreditsAndSavedOutfitSection({super.key});

  @override
  Widget build(BuildContext context) {
    final model = OutfitGenerateNewViewModel.provide(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        return SizedBox(
          height: constraints.maxHeight,
          width: constraints.maxWidth,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Expanded(
                //   child: Align(
                //     alignment: Alignment.center,
                //     child: _buildCreditsSection(
                //       model,
                //       constraints.maxWidth,
                //       () {
                //         model.navigateToCredits(context);
                //       },
                //     ),
                //   ),
                // ),
                // const SizedBox(width: 16),
                Expanded(
                  child: Align(
                    alignment: Alignment.center,
                    child: _buildSavedOutfitButton(
                      model,
                      context,
                      constraints.maxWidth,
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
    OutfitGenerateNewViewModel model,
    double maxWidth,
    GestureTapCallback? onTap,
  ) {
    final hasCredits = (model.user?.credits ?? 0) > 0;

    if (hasCredits) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 12),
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
          padding: const EdgeInsets.symmetric(vertical: 12),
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

  Widget _buildSavedOutfitButton(
    OutfitGenerateNewViewModel model,
    BuildContext context,
    double maxWidth,
  ) {
    return InkWell(
      onTap: () => model.openSavedOutfits(context),
      child: Container(
        width: double.infinity,
        height: 45,
        // padding: const EdgeInsets.symmetric(vertical: 12),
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
            Icon(MdiIcons.tshirtCrewOutline, color: Colors.black, size: 22),
            const SizedBox(width: 8),
            Text(
              'Saved Outfits',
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

class CentralDisplayArea extends StatefulWidget {
  const CentralDisplayArea({super.key, required this.shouldAnimate});

  final bool shouldAnimate;

  @override
  State<CentralDisplayArea> createState() => _CentralDisplayAreaState();
}

class _CentralDisplayAreaState extends State<CentralDisplayArea>
    with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    final model = OutfitGenerateNewViewModel.provide(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = constraints.maxWidth * 0.78;
        final double centerSize = cardWidth * 0.5; // smaller button

        bool hasEssential = model.getEssential();

        return Container(
          height: constraints.maxHeight,
          width: constraints.maxWidth,
          decoration: BoxDecoration(
            color: Color(0x33FFFFFF),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(24),
              topLeft: Radius.circular(24),
            ),
            border: Border.all(color: Color(0x4DFFFFFF), width: 1),
          ),

          child: Column(
            key: model.keyCentralDisplay,
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: Stack(
                  key: model.centralAreaKey,
                  alignment: Alignment.center,
                  clipBehavior: Clip.none,
                  children: [
                    _buildGrid(model),

                    GenerateButton(
                      hasEssential: hasEssential,
                      isCreatingOutfit: model.isCreatingOutfit,
                      onTap: () {
                        model.generateOutfit(context);
                      },
                      size: centerSize,
                    ),
                  ],
                ),
              ),

              Container(
                width: constraints.maxWidth,
                padding: EdgeInsets.symmetric(horizontal: 8),
                color: Color(0xFFF2EFED),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: _buildCreditsSection(
                        model,
                        constraints.maxWidth,
                        () {},
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: _buildTopUp(model, constraints.maxWidth, () {}),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCreditsSection(
    OutfitGenerateNewViewModel model,
    double maxWidth,
    GestureTapCallback? onTap,
  ) {
    final hasCredits = (model.user?.credits ?? 0) > 0;

    if (hasCredits) {
      return Container(
        height: 45,
        padding: EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Color(0x80F2EFED),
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
          height: 45,
          padding: EdgeInsets.symmetric(horizontal: 8),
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

  Widget _buildTopUp(
    OutfitGenerateNewViewModel model,
    double maxWidth,
    GestureTapCallback? onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 45,
        padding: EdgeInsets.symmetric(horizontal: 8),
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
            Icon(MdiIcons.handCoinOutline, color: Colors.black, size: 22),
            const SizedBox(width: 8),
            Text(
              'Top Up',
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

  // --------------------------------------------------------------------------
  // 2-Column Grid (Max 10 items)
  // --------------------------------------------------------------------------

  Widget _buildGrid(OutfitGenerateNewViewModel model) {
    final items = model.selectedItems.take(10).toList();

    return GridView.builder(
      shrinkWrap: true,
      controller: model.gridController,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 24.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.75, // matches your screenshot proportions
      ),
      itemCount: items.length,
      itemBuilder: (_, index) {
        final item = items[index];
        final isFading = model.currentAnimation?.item.id == item.id;

        return AnimatedOpacity(
          duration: const Duration(milliseconds: 220),
          opacity: isFading ? 0 : 1,
          child: Stack(
            children: [
              // Card image
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.07),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Image.network(
                    item.images?.original ?? "",
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: const Color(0xFFF5F5F5),
                      child: const Center(
                        child: Icon(
                          Icons.error_outline,
                          size: 48,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Remove button
              Positioned(
                top: 8,
                right: (index % 2 == 0) ? null : 8,
                left: (index % 2 == 0) ? 8 : null,
                child: GestureDetector(
                  onTap: () => model.removeItem(item),
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.18),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.close,
                      size: 16,
                      color: Colors.redAccent,
                    ),
                  ),
                ),
              ),
            ],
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
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(
        begin: 0,
        end: isCreatingOutfit ? 1 : 0, // animate only when true
      ),
      duration: const Duration(seconds: 60),
      // 0 → 100% in 60s
      curve: Curves.linear,
      builder: (context, progress, child) {
        return CustomPaint(
          painter: isCreatingOutfit ? CircularProgressBorder(progress) : null,
          child: child,
        );
      },
      child: GestureDetector(
        onTap: hasEssential ? onTap : null,
        child: Container(
          alignment: Alignment.center,
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xCCE8D7C4),
            border: Border.all(color: const Color(0xFFF8A543), width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.15),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: isCreatingOutfit
              ? GeneratingAnimation(size: size)
              : GenerateText(hasEssential: hasEssential, size: size),
        ),
      ),
    );
  }
}

class CircularProgressBorder extends CustomPainter {
  final double progress;

  CircularProgressBorder(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFF8A543)
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final rect = Rect.fromLTWH(0, 0, size.width, size.height);

    // Start at 12 o'clock
    const startAngle = -3.14159 / 2;

    canvas.drawArc(
      rect.deflate(1.5), // inside the circle
      startAngle,
      2 * 3.14159 * progress, // % of the full circle
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CircularProgressBorder oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
