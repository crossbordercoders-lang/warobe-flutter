import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/models/item.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/wardrobe.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/dot.background.painter.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/loader.dart';

@RoutePage()
class WardrobeScreen extends StatelessWidget {
  const WardrobeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return WardrobeViewModel.buildWithProvider(
      builder: (_, _) {
        return const _Wardrobe();
      },
    );
  }
}

class _Wardrobe extends StatefulWidget {
  const _Wardrobe();

  @override
  State<_Wardrobe> createState() => _WardrobeState();
}

class _WardrobeState extends State<_Wardrobe>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final model = WardrobeViewModel.provide(context);

    if (model.categories.isNotEmpty && _tabController == null) {
      _tabController = TabController(
        length: model.categories.length,
        vsync: this,
      );

      _tabController!.addListener(() {
        if (_tabController!.indexIsChanging) return; // wait for settle
        final category = model.categories[_tabController!.index];
        model.loadItems(category, page: 1); // will use cache if available
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final model = WardrobeViewModel.provide(context);
    final hasCategories = model.categories.isNotEmpty;

    if (!hasCategories) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: Center(child: Loader()),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "My Items",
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
                model.navigateToAddItems(context);
              },
            ),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,

          isScrollable: true,
          indicatorSize: TabBarIndicatorSize.label,
          // underline matches text
          indicator: UnderlineTabIndicator(
            borderSide: BorderSide(
              width: 3,
              color: Colors.black, // underline color
            ),
          ),
          labelStyle: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15.0,
            fontFamily: 'PlaywriteUSModern',
          ),
          unselectedLabelStyle: TextStyle(
            fontWeight: FontWeight.normal,
            fontSize: 15.0,
            fontFamily: 'PlaywriteUSModern',
          ),
          labelColor: Color(0xFF3B2E2E),
          // selected text
          unselectedLabelColor: Color(0xFF8D8181),
          // unselected text
          tabs: model.categories.map((c) {
            return Tab(text: c.name ?? 'Category ${c.id}');
          }).toList(),
          // 👇 ensures left alignment (tabs start from left edge)
          tabAlignment: TabAlignment.start,
        ),
      ),
      body: CustomPaint(
        painter: DotBackgroundPainter(),
        child: TabBarView(
          controller: _tabController,
          children: model.categories
              .map((c) => CategoryPage(category: c))
              .toList(),
        ),
      ),
    );
  }
}

class CategoryPage extends StatefulWidget {
  final Item category;

  const CategoryPage({super.key, required this.category});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  late final ScrollController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ScrollController()..addListener(_onScroll);

    // Ensure first page is loaded (safe: cached if already loaded)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final vm = WardrobeViewModel.provide(context, listen: false);
      vm.loadItems(widget.category, page: 1);
    });
  }

  void _onScroll() {
    final vm = WardrobeViewModel.provide(context, listen: false);
    if (_controller.position.pixels >=
        _controller.position.maxScrollExtent - 200) {
      if (vm.hasMore(widget.category)) {
        vm.loadMore(widget.category);
      }
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onScroll);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final model = WardrobeViewModel.provide(context);

    final items = model.getItems(widget.category);
    final loading = model.isLoading(widget.category);
    final hasMore = model.hasMore(widget.category);

    if (items.isEmpty && loading) {
      return const Center(child: Loader());
    }

    if (items.isEmpty && !loading) {
      return const Center(
        child: Text(
          'No items found.',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            fontFamily: "PlaywriteUSModern",
            color: Color(0xFF171511),
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => model.refreshCategory(widget.category),
      child: GridView.builder(
        controller: _controller,
        padding: EdgeInsets.all(16.0),
        physics: const BouncingScrollPhysics(),
        itemCount: items.length + ((loading || hasMore) ? 1 : 0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.9,
        ),
        itemBuilder: (context, index) {
          if (index >= items.length) {
            // Footer loader (shows while loading or when more pages exist)
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(child: Loader()),
            );
          }

          final wardrobe = items[index];
          return GestureDetector(
            onTap: () => model.navigateToDetail(context, wardrobe),
            child: Hero(
              tag: 'item-picture-${wardrobe.id}',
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
                          wardrobe.images?.original ?? '',
                          fit: BoxFit.cover,
                          width: double.infinity,
                          errorBuilder: (context, error, stackTrace) =>
                              Image.asset(
                                "assets/images/placeholder.png",
                                fit: BoxFit.cover,
                                width: double.infinity,
                              ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),

                  /// Outfit Title
                  Text(
                    wardrobe.name ?? '',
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
    );
  }
}
