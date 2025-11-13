import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/models/closets.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/closets.viewmodel.dart';
import 'package:wardrobe_flutter/core/services/helpers/navigation.helper.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/dot.background.painter.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/loader.dart';

@RoutePage()
class MyClosetsScreen extends StatelessWidget {
  const MyClosetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ClosetsViewModel.buildWithProvider(
      builder: (_, _) {
        return const _Closets();
      },
    );
  }
}

class _Closets extends StatelessWidget {
  const _Closets();

  @override
  Widget build(BuildContext context) {
    ClosetsViewModel model = ClosetsViewModel.provide(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "My Closets",
          style: TextStyle(
            fontFamily: "PlaywriteUSTrad",
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.black87,
          ),
        ),
        iconTheme: IconThemeData(color: Colors.black87),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: IconButton(
              icon: const Icon(Icons.add),
              onPressed: () {
                model.navigateToCreateCloset(context);
              },
              tooltip: 'Create closet',
            ),
          ),
        ],
      ),
      body: CustomPaint(
        painter: DotBackgroundPainter(),
        child: RefreshIndicator(
          onRefresh: () async {
            model.getMyClosets(context);
          },
          child: model.loading
              ? Center(child: Loader())
              : ListView.separated(
                  padding: EdgeInsets.only(
                    left: 16.0,
                    top: 16.0,
                    right: 16.0,
                    bottom: 88.0,
                  ),
                  physics: BouncingScrollPhysics(),
                  primary: true,
                  itemBuilder: (context, index) {
                    return ClosetItem(closet: model.closets[index]);
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: 20);
                  },
                  itemCount: model.closets.length,
                ),
        ),
      ),
    );
  }
}

class ClosetItem extends StatelessWidget {
  final Closet closet;

  const ClosetItem({super.key, required this.closet});

  @override
  Widget build(BuildContext context) {

    ClosetsViewModel model = ClosetsViewModel.provide(context);

    return InkWell(
      onTap: () {
        NavigationHelper.navigateToClosetDetail(context, closet);
      },
      borderRadius: BorderRadius.circular(16),
      splashColor: Colors.grey.withValues(alpha: 0.2),
      highlightColor: Colors.grey.withValues(alpha: 0.1),
      child: Container(
        decoration: BoxDecoration(
          color: model.fromHex(closet.colorCode),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            // Top shadow
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              offset: const Offset(0, -2),
              // goes upward
              blurRadius: 4,
              spreadRadius: 1,
            ), // Bottom shadow
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              offset: const Offset(0, 2),
              // goes downward
              blurRadius: 4,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    // optional rounded corners
                    child: Image.network(
                      closet.image?.thumb ?? closet.defaultImage ?? '',
                      width: 36,
                      height: 36,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => const Icon(
                        Icons.folder,
                        size: 36,
                        color: Color(0xFF877064),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Title & Subtitle
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        closet.name ?? '',
                        style: const TextStyle(
                          fontFamily: "PlaywriteUSModern",
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Color(0xFF3A3A3A),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        "${closet.itemCount} item(s) - ${closet.outfitCount} saved outfit(s)",
                        style: const TextStyle(
                          fontFamily: "PlaywriteUSModern",
                          fontWeight: FontWeight.normal,
                          fontSize: 14,
                          color: Color(0xFF877064),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // Grid with 4 items
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 4,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemBuilder: (context, index) {
                  final images = closet.closetImages ?? [];

                  if (index < images.length) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Stack(
                        children: [
                          // Your image
                          Image.network(
                            images[index].image ?? '',
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                            errorBuilder: (context, error, stackTrace) {
                              return Image.asset(
                                'assets/images/placeholder.png',
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                              );
                            },
                          ),

                          // Gradient overlay
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.black.withValues(alpha: 0.5),
                                  Colors.transparent,
                                ],
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  } else {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Stack(
                        children: [
                          // Your image
                          Image.asset(
                            'assets/images/placeholder.png',
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                          ),

                          // Gradient overlay
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.black.withValues(alpha: 0.5),
                                  Colors.transparent,
                                ],
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
