import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/outfit.sheet.list.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/dot.background.painter.dart';

class SavedOutfitsSheet extends StatelessWidget {
  const SavedOutfitsSheet({super.key, required this.visibleHeight});

  final double visibleHeight;

  @override
  Widget build(BuildContext context) {
    return OutfitSheetListViewModel.buildWithProvider(
      builder: (_, _) {
        return _SavedOutfitsSheetState(visibleHeight: visibleHeight);
      },
      closet: null,
    );
  }
}

class _SavedOutfitsSheetState extends StatelessWidget {
  const _SavedOutfitsSheetState({required this.visibleHeight});

  final double visibleHeight;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    OutfitSheetListViewModel model = OutfitSheetListViewModel.provide(context);

    return DraggableScrollableSheet(
      snap: true,
      initialChildSize: (visibleHeight * 0.1) / visibleHeight,
      minChildSize: (visibleHeight * 0.1) / visibleHeight,
      maxChildSize: 1.0,
      snapAnimationDuration: Duration(milliseconds: 300),
      builder: (context, scrollController) {
        return SafeArea(
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(0, -3),
                ),
              ],
            ),
            child: CustomPaint(
              painter: DotBackgroundPainter(),
              child: SingleChildScrollView(
                controller: scrollController,
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: size.height * 0.015,
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 40,
                            height: 4,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade400,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(
                              "Save Outfits",
                              style: TextStyle(
                                fontSize: size.width * 0.045,
                                fontWeight: FontWeight.w600,
                                fontFamily: "PlaywriteUSModern",
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    GridView.builder(
                      controller: scrollController,
                      shrinkWrap: true,
                      padding: EdgeInsets.only(
                        left: 16.0,
                        top: 16.0,
                        right: 16.0,
                        bottom: 80.0,
                      ),
                      physics: const NeverScrollableScrollPhysics(),
                      primary: false,
                      itemCount: model.outfits.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                            childAspectRatio: 0.9,
                          ),
                      itemBuilder: (context, index) {
                        final item = model.outfits[index];
                        final isSelected = model.selectedOutfits.contains(
                          item.id,
                        );

                        return GestureDetector(
                          onTap: () {
                            if (model.closet != null) {
                              model.toggleSelect(item.id!);
                            } else {
                              model.navigateToDetail(context, item);
                            }
                          },
                          child: Hero(
                            tag: 'outfit-picture-${item.id}',
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                /// Outfit Image with radius + shadow
                                Expanded(
                                  child: Stack(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          // Rounded corners
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withValues(
                                                alpha: 0.08,
                                              ),
                                              spreadRadius: 1,
                                              blurRadius: 6,
                                              offset: const Offset(
                                                0,
                                                3,
                                              ), // subtle shadow below
                                            ),
                                          ],
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          child: Image.network(
                                            item.ai?.thumb ?? '',
                                            fit: BoxFit.cover,
                                            width: double.infinity,
                                            errorBuilder:
                                                (
                                                  context,
                                                  error,
                                                  stackTrace,
                                                ) => Image.asset(
                                                  "assets/images/placeholder.png",
                                                  fit: BoxFit.cover,
                                                ),
                                          ),
                                        ),
                                      ),

                                      // ✅ Selection overlay
                                      if (model.closet != null)
                                        Positioned.fill(
                                          child: AnimatedContainer(
                                            duration: const Duration(
                                              milliseconds: 200,
                                            ),
                                            decoration: BoxDecoration(
                                              color: isSelected
                                                  ? Colors.black.withValues(
                                                      alpha: 0.4,
                                                    )
                                                  : Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: isSelected
                                                ? const Center(
                                                    child: Icon(
                                                      Icons.check_circle,
                                                      color: Colors.white,
                                                      size: 40,
                                                    ),
                                                  )
                                                : null,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 6),

                                /// Outfit Title
                                Text(
                                  item.name ?? '',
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
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
