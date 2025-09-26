import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/closet.detail..viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/dot.background.painter.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/loader.dart';

@RoutePage()
class ClosetDetailScreen extends StatelessWidget {
  const ClosetDetailScreen({super.key, required this.closet});

  final Closet closet;

  @override
  Widget build(BuildContext context) {
    return ClosetDetailViewModel.buildWithProvider(
      builder: (_, _) {
        return _Closet();
      },
      closet: closet,
    );
  }
}

class _Closet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    ClosetDetailViewModel model = ClosetDetailViewModel.provide(context);

    const int maxVisibleImages = 2;
    const double imageRadius = 20;
    const double overlapAmount = 20; // How much to shift each image to the left
    final itemsListCount = model.closet.items?.length ?? 0;

    double width = itemsListCount > 2
        ? 80
        : (itemsListCount > maxVisibleImages
                      ? maxVisibleImages
                      : itemsListCount) *
                  overlapAmount +
              (imageRadius * 2 - overlapAmount);

    debugPrint('width $width');

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black87),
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
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert), // 3 dots icon
              onSelected: (value) {
                if (value == 'edit') {
                  model.editCloset(context); // 👉 your edit handler
                } else if (value == 'delete') {
                  model.confirmDeleteCloset(context); // 👉 your delete handler
                }
              },
              itemBuilder: (BuildContext context) => [
                const PopupMenuItem<String>(
                  value: 'edit',
                  child: Row(
                    children: [
                      Icon(Icons.edit_outlined, size: 18),
                      SizedBox(width: 8),
                      Text(
                        'Edit',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          fontFamily: "PlaywriteUSModern",
                          color: Color(0xFF171511),
                        ),
                      ),
                    ],
                  ),
                ),
                const PopupMenuItem<String>(
                  value: 'delete',
                  child: Row(
                    children: [
                      Icon(Icons.delete_outlined, size: 18),
                      SizedBox(width: 8),
                      Text(
                        'Delete',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          fontFamily: "PlaywriteUSModern",
                          color: Color(0xFF171511),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: CustomPaint(
        painter: DotBackgroundPainter(),
        child: model.loading
            ? Center(child: Loader())
            : SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 16),
                    // 🔹 Closet Name & Saved Outfits count
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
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
                                  "${model.closet.name}",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: "PlaywriteUSModern",
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "${model.closet.itemCount} item(s) | ${model.closet.outfitCount} Saved Outfits\nLast updated on ${model.updatedDate(context)}",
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
                          if (model.closet.items?.isNotEmpty == true) ...{
                            SizedBox(
                              width: width,
                              height: imageRadius * 2,
                              child: Stack(
                                children: [
                                  ...List.generate(
                                    itemsListCount > maxVisibleImages
                                        ? maxVisibleImages
                                        : itemsListCount,
                                    (index) {
                                      final item = model.closet.items![index];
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
                                  if (itemsListCount > maxVisibleImages)
                                    Positioned(
                                      right: 0,
                                      // Using right: 0 works well with a fixed width
                                      child: CircleAvatar(
                                        backgroundColor: const Color(
                                          0xFFF2EDEB,
                                        ),
                                        radius: imageRadius,
                                        child: Text(
                                          "+${itemsListCount - maxVisibleImages}",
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
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    Divider(),

                    const SizedBox(height: 20),

                    // 🔹 Saved Outfits horizontal scroll
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: const Text(
                        "Saved Outfits",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          fontFamily: "PlaywriteUSModern",
                          color: Color(0xFF171511),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    if (model.closet.outfits?.isEmpty == true) ...{
                      EmptyClosetWidget(
                        onAddOutfit: () => model.navigateToMyOutfits(context),
                      ),
                    } else ...{
                      SizedBox(
                        height: 300,
                        child: ListView.separated(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          scrollDirection: Axis.horizontal,
                          itemCount: model.closet.outfits?.length ?? 0,
                          separatorBuilder: (_, _) => const SizedBox(width: 12),
                          itemBuilder: (context, index) {
                            final item = model.closet.outfits![index];
                            final createdOn = item.getCreatedDate();
                            debugPrint('item.getCreatedDate() $createdOn');

                            return SizedBox(
                              width: 200,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Stack(
                                      children: [
                                        // Image with shadow
                                        InkWell(
                                          onTap: () =>
                                              model.navigateToOutfitDetail(
                                                context,
                                                item,
                                              ),
                                          splashColor: Colors.grey.withValues(
                                            alpha: 0.2,
                                          ),
                                          highlightColor: Colors.grey
                                              .withValues(alpha: 0.1),
                                          child: Hero(
                                            tag: 'outfit-picture-${item.id}',
                                            child: Container(
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.black
                                                        .withValues(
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
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                child: Image.network(
                                                  item.ai?.original ?? '',
                                                  fit: BoxFit.cover,
                                                  width: double.infinity,
                                                  errorBuilder:
                                                      (
                                                        context,
                                                        error,
                                                        stackTrace,
                                                      ) => Image.asset(
                                                        'assets/images/placeholder.png',
                                                        fit: BoxFit.cover,
                                                        height: double.infinity,
                                                      ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),

                                        // Small delete icon at top-right
                                        Positioned(
                                          top: 6,
                                          right: 6,
                                          child: GestureDetector(
                                            onTap: () {
                                              model.deleteOutfit(context, item);
                                            },
                                            child: Container(
                                              padding: const EdgeInsets.all(8),
                                              decoration: BoxDecoration(
                                                color: Colors.black.withValues(
                                                  alpha: 0.4,
                                                ),
                                                shape: BoxShape.circle,
                                              ),
                                              child: const Icon(
                                                Icons.delete_outline,
                                                size: 16,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    item.name ?? '',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Color(0xFF171511),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: 'PlaywriteUSModern',
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    createdOn ?? '',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Color(0xFF877664),
                                      fontSize: 14,
                                      fontFamily: 'PlaywriteUSModern',
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    },

                    if (model.closet.outfits?.isNotEmpty == true)
                      const SizedBox(height: 20),

                    // 🔹 Generate Outfit Button
                    if (model.closet.outfits?.isNotEmpty == true)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => model.navigateToMyOutfits(context),
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24),
                              ),
                              minimumSize: const Size.fromRadius(24),
                              backgroundColor: Color(0xFFFDBA74),
                              elevation: 3,
                            ),
                            child: const Text(
                              "Add Outfits",
                              style: TextStyle(
                                fontFamily: "PlaywriteUSModern",
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(height: 20),

                    Divider(),

                    const SizedBox(height: 20),

                    // 🔹 Items Grid
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: const Text(
                        "Items in this Closet",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          fontFamily: "PlaywriteUSModern",
                          color: Color(0xFF171511),
                        ),
                      ),
                    ),

                    if (model.closet.items?.isNotEmpty == true) ...{
                      GridView.builder(
                        itemCount: itemsListCount,
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 20,
                        ),
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 8,
                              mainAxisSpacing: 8,
                              childAspectRatio: 1,
                            ),
                        itemBuilder: (context, index) {
                          final item = model.closet.items![index];

                          return InkWell(
                            onTap: () =>
                                model.navigateToAddItemScreen(context, item),
                            splashColor: Colors.grey.withValues(alpha: 0.2),
                            highlightColor: Colors.grey.withValues(alpha: 0.1),
                            child: Hero(
                              tag: 'item-picture-${item.id}',
                              child: Stack(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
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
                                    alignment: Alignment.center,
                                    child: AspectRatio(
                                      aspectRatio: 1 / 1,
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: Image.network(
                                          item.images?.original ?? '',
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (
                                                context,
                                                error,
                                                stackTrace,
                                              ) => Image.asset(
                                                'assets/images/placeholder.png',
                                                fit: BoxFit.cover,
                                              ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  // 🗑️ Small delete icon at top-right
                                  Positioned(
                                    top: 6,
                                    right: 6,
                                    child: GestureDetector(
                                      onTap: () {
                                        model.deleteItem(context, item);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: Colors.black.withValues(
                                            alpha: 0.4,
                                          ),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.delete_outline,
                                          size: 16,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    } else ...{
                      SizedBox(height: 16),
                      EmptyItemsWidget(
                        onAddOutfit: () => model.navigateToMyItems(context),
                      ),
                    },

                    if (model.closet.items?.isNotEmpty == true)
                      const SizedBox(height: 8),

                    // 🔹 Generate Outfit Button
                    if (model.closet.items?.isNotEmpty == true)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => model.navigateToMyItems(context),
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24),
                              ),
                              minimumSize: const Size.fromRadius(24),
                              backgroundColor: Color(0xFFFDBA74),
                              elevation: 3,
                            ),
                            child: const Text(
                              "Add Items",
                              style: TextStyle(
                                fontFamily: "PlaywriteUSModern",
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),

                    SizedBox(height: 24),
                  ],
                ),
              ),
      ),
    );
  }
}

class EmptyClosetWidget extends StatelessWidget {
  final VoidCallback onAddOutfit;

  const EmptyClosetWidget({super.key, required this.onAddOutfit});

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
                child: const Icon(
                  Icons.checkroom, // wardrobe / clothes icon
                  size: 64,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 20),

              // Title
              Text(
                "Your closet outfit(s) are empty",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: "PlaywriteUSModern",
                  color: Color(0xFF171511),
                ),
              ),

              const SizedBox(height: 8),

              // Subtitle
              Text(
                "Add outfits to get started",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.normal,
                  fontFamily: "PlaywriteUSModern",
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 20),

              // Button
              ElevatedButton.icon(
                onPressed: onAddOutfit,
                icon: const Icon(Icons.add, color: Colors.white),
                label: const Text(
                  "Add Outfit",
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

class EmptyItemsWidget extends StatelessWidget {
  final VoidCallback onAddOutfit;

  const EmptyItemsWidget({super.key, required this.onAddOutfit});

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
                "Your closet item(s) are empty",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: "PlaywriteUSModern",
                  color: Color(0xFF171511),
                ),
              ),

              const SizedBox(height: 8),

              // Subtitle
              Text(
                "Add items to get started",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.normal,
                  fontFamily: "PlaywriteUSModern",
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 20),

              // Button
              ElevatedButton.icon(
                onPressed: onAddOutfit,
                icon: const Icon(Icons.add, color: Colors.white),
                label: const Text(
                  "Add Items",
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
