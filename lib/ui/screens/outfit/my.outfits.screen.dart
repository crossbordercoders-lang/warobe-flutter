import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/outfit.list.viewmodel.dart';

@RoutePage()
class MyOutfitScreen extends StatelessWidget {
  const MyOutfitScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return OutfitListViewModel.buildWithProvider(
      builder: (_, _) {
        return _Outfit();
      },
    );
  }
}

class _Outfit extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    OutfitListViewModel model = OutfitListViewModel.provide(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "My Outfits",
          style: TextStyle(
            fontFamily: "PlaywriteUSTrad",
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Color(0xFF121417),
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async => model.getOutfits(context),
        child: GridView.builder(
          controller: model.scrollController,
          padding: EdgeInsets.all(16.0),
          physics: const BouncingScrollPhysics(),
          itemCount: model.outfits.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.9,
          ),
          itemBuilder: (context, index) {
            final item = model.outfits[index];
            return GestureDetector(
              onTap: () => model.navigateToDetail(context, item),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Outfit Image with radius + shadow
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          12,
                        ), // Rounded corners
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),
                            spreadRadius: 1,
                            blurRadius: 6,
                            offset: const Offset(0, 3), // subtle shadow below
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          item.ai?.thumb ?? '',
                          fit: BoxFit.cover,
                          width: double.infinity,
                          errorBuilder: (context, error, stackTrace) => Center(
                            child: Image.asset(
                              "assets/images/placeholder.png",
                              fit: BoxFit.contain,
                              width: 100,
                              color: Colors.black.withValues(alpha: 0.5),
                            ),
                          ),
                        ),
                      ),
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
            );
            ;
          },
        ),
      ),
    );
  }
}
