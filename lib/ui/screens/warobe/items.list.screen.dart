import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/item.list.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/dot.background.painter.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/loader.dart';

@RoutePage()
class MyItemsScreen extends StatelessWidget {
  const MyItemsScreen({super.key, this.closet});

  final Closet? closet;

  @override
  Widget build(BuildContext context) {
    return ItemListViewModel.buildWithProvider(
      builder: (_, _) {
        return _Outfit();
      },
      closet: closet,
    );
  }
}

class _Outfit extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    ItemListViewModel model = ItemListViewModel.provide(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.black87),
        title: const Text(
          "My Items",
          style: TextStyle(
            fontFamily: "PlaywriteUSTrad",
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.black87,
          ),
        ),
        actions: [
          if (model.closet != null && model.items.isNotEmpty)
            IconButton(
              onPressed: () => model.toggleSelectAll(),
              icon: Icon(
                model.selectedItems.length == model.items.length
                    ? MdiIcons.selectOff
                    : MdiIcons.selectAll,
              ),
              padding: EdgeInsets.symmetric(horizontal: 16),
            ),
        ],
      ),
      body: CustomPaint(
        painter: DotBackgroundPainter(),
        child: RefreshIndicator(
          onRefresh: () async => model.getItems(context),
          child: (model.loading && model.items.isEmpty)
              ? Center(child: Loader())
              : model.isEmptyOutfits
              ? EmptyOutfitWidget(
                  onAddOutfit: () {
                    model.navigateToCreateItem(context);
                  },
                )
              : GridView.builder(
                  controller: model.scrollController,
                  padding: EdgeInsets.only(
                    left: 16.0,
                    top: 16.0,
                    right: 16.0,
                    bottom: 80.0,
                  ),
                  physics: const BouncingScrollPhysics(),
                  itemCount: model.items.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.9,
                  ),
                  itemBuilder: (context, index) {
                    final item = model.items[index];
                    final isSelected = model.selectedItems.contains(item.id);

                    return GestureDetector(
                      onTap: () {
                        if (model.closet != null) {
                          model.toggleSelect(item.id!);
                        } else {
                          model.navigateToDetail(context, item);
                        }
                      },
                      child: Hero(
                        tag: 'item-picture-${item.id}',
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// Outfit Image with radius + shadow
                            Expanded(
                              child: Stack(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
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
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.network(
                                        item.images?.original ?? '',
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
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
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
        ),
      ),

      // ✅ Floating button (only when items selected)
      floatingActionButton:
          model.closet != null && model.selectedItems.isNotEmpty
          ? FloatingActionButton.extended(
              onPressed: () => model.addToCloset(context),
              icon: const Icon(Icons.check, color: Colors.white),
              label: const Text(
                "Add to Closet",
                style: TextStyle(
                  fontFamily: "PlaywriteUSModern",
                  color: Colors.white,
                ),
              ),
              backgroundColor: Color(0xFFFDBA74),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              extendedPadding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 12,
              ),
              elevation: 3,
            )
          : null,
    );
  }
}

class EmptyOutfitWidget extends StatelessWidget {
  final VoidCallback onAddOutfit;

  const EmptyOutfitWidget({super.key, required this.onAddOutfit});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Wardrobe-like placeholder using an icon
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  MdiIcons.tshirtCrewOutline, // wardrobe / clothes icon
                  size: 64,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 20),

              // Title
              Text(
                "No items found",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: "PlaywriteUSModern",
                  color: Color(0xFF171511),
                ),
              ),

              const SizedBox(height: 20),

              // Button
              ElevatedButton.icon(
                onPressed: onAddOutfit,
                icon: const Icon(Icons.add, color: Colors.white),
                label: const Text(
                  "Add new item",
                  style: TextStyle(
                    fontFamily: "PlaywriteUSModern",
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  minimumSize: const Size.fromRadius(24),
                  backgroundColor: Color(0xFFFDBA74),
                  elevation: 3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
