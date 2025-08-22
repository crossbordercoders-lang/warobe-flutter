import 'dart:math';
import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// -------------------- DATA --------------------

final Map<String, List<String>> categoryItems = {
  "Tops": [
    "https://rukminim2.flixcart.com/image/612/612/xif0q/shirt/n/d/j/xl-new-classy-white-shubhflax-original-imah7tuhghgrg5zr.jpeg?q=70",
    "https://rukminim2.flixcart.com/image/612/612/xif0q/shirt/5/a/g/m-men-regular-slim-fit-solid-button-down-collar-formal-shirt-original-imahycvg4uzh4myz.jpeg?q=70",
    "https://rukminim2.flixcart.com/image/612/612/l2urv680/shirt/l/l/v/m-men-slim-fit-solid-mandarin-collar-casual-shirt-mildin-original-image3grbehs7b7a.jpeg?q=70",
  ],
  "Bottoms": [
    "https://rukminim2.flixcart.com/image/612/612/xif0q/trouser/u/v/c/34-kctr-xyz-cbrd-stlg-fubar-original-imah6zzyjwtnh6va.jpeg?q=70",
    "https://rukminim2.flixcart.com/image/612/612/xif0q/trouser/x/u/j/28-mt-sb-mancrew-original-imagh79hzsacmnep.jpeg?q=70",
    "https://rukminim2.flixcart.com/image/612/612/xif0q/trouser/p/o/s/30-formal-trouser-navy-blue-aarati-enterprise-original-imah7fftaazhrqy4.jpeg?q=70",
  ],
  "Shoes": [
    "https://rukminim2.flixcart.com/image/612/612/xif0q/shoe/y/t/k/-original-imagzry4bykfpxap.jpeg?q=70",
    "https://rukminim2.flixcart.com/image/612/612/xif0q/shoe/u/u/p/12-nw-241-vip-officeshoe-big-12-12-aacrab-black-original-imahdhz4x4wpmx8k.jpeg?q=70",
  ],
  "Accessories": [
    "https://rukminim2.flixcart.com/image/612/612/xif0q/hand-bag-purse/g/x/l/-original-imagsy433w352gqg.jpeg?q=70",
    "https://rukminim2.flixcart.com/image/612/612/xif0q/wallet/r/b/k/nylon-wallet-with-zipper-black-wallet-original-imahf23j73vhd7f3.jpeg?q=70",
    "https://rukminim2.flixcart.com/image/612/612/xif0q/watch/c/c/r/-original-imagsg6hhy6bdf5w.jpeg?q=70",
  ],
};

/// -------------------- PROVIDER --------------------

class OutfitProvider extends ChangeNotifier {
  String _category = "Tops";
  final Map<String, dynamic> _selected = {};
  final List<String> _selectedUrls = [];

  String get category => _category;

  List<String> get selectedUrls => List.unmodifiable(_selectedUrls);

  bool get canGenerateOutfit {
    bool hasTops = _selected.values.any((item) => item['category'] == 'Tops');
    bool hasBottoms = _selected.values.any(
      (item) => item['category'] == 'Bottoms',
    );
    return hasTops && hasBottoms;
  }

  void changeCategory(String c) {
    if (_category != c) {
      _category = c;
      notifyListeners();
    }
  }

  bool isSelected(String url) => _selectedUrls.contains(url);

  bool addItem(String url, String category) {
    if (_selectedUrls.length >= 10 || _selectedUrls.contains(url)) return false;
    _selected[url] = {'url': url, 'category': category};
    _selectedUrls.add(url);
    notifyListeners();
    return true;
  }

  void removeItem(String url) {
    _selected.remove(url);
    _selectedUrls.remove(url);
    notifyListeners();
  }

  void toggleFromGrid(String url, String category) {
    if (isSelected(url)) {
      removeItem(url);
    } else {
      addItem(url, category);
    }
  }

  void clearSelected() {
    _selected.clear();
    _selectedUrls.clear();
    notifyListeners();
  }
}

/// -------------------- SCREEN --------------------

@RoutePage()
class OutfitBuilderScreen extends StatefulWidget {
  const OutfitBuilderScreen({super.key});

  @override
  State<OutfitBuilderScreen> createState() => _OutfitBuilderScreenState();
}

class _OutfitBuilderScreenState extends State<OutfitBuilderScreen>
    with TickerProviderStateMixin {
  final GlobalKey _circleKey = GlobalKey();
  String? _generatedImageUrl;
  bool _isLoading = false;

  Future<void> _flyToCenter({
    required BuildContext tileContext,
    required String imageUrl,
    required String category,
  }) async {
    final provider = context.read<OutfitProvider>();

    if (provider.isSelected(imageUrl) || provider.selectedUrls.length >= 10) {
      provider.toggleFromGrid(imageUrl, category);
      return;
    }

    final overlay = Overlay.of(context);
    if (overlay == null) {
      provider.addItem(imageUrl, category);
      return;
    }

    final renderBoxStart = tileContext.findRenderObject() as RenderBox?;
    final startOffset =
        renderBoxStart?.localToGlobal(Offset.zero) ?? Offset.zero;
    final startSize = renderBoxStart?.size ?? const Size(100, 100);

    final circleBox =
        _circleKey.currentContext?.findRenderObject() as RenderBox?;
    final circleOffset = circleBox?.localToGlobal(Offset.zero) ?? Offset.zero;
    final circleSize = circleBox?.size ?? const Size(260, 260);
    final endCenter =
        circleOffset + Offset(circleSize.width / 2, circleSize.height / 2);

    OverlayEntry? entry;

    entry = OverlayEntry(
      builder: (_) {
        return _FlyingImage(
          imageUrl: imageUrl,
          startRect: Rect.fromLTWH(
            startOffset.dx,
            startOffset.dy,
            startSize.width,
            startSize.height,
          ),
          endCenter: endCenter,
          duration: const Duration(milliseconds: 650),
          curve: Curves.easeOutCubic,
          onAnimationComplete: () {
            entry?.remove();
            provider.addItem(imageUrl, category);
          },
        );
      },
    );

    overlay.insert(entry);
  }

  Future<void> _generateOutfit() async {
    setState(() {
      _isLoading = true;
      _generatedImageUrl = null;
    });

    final provider = context.read<OutfitProvider>();
    final selectedItems = provider._selected.values
        .map((item) => item['category'])
        .toSet();
    final prompt =
        "Generate a single realistic image of a person wearing an outfit that consists of the following items: ${selectedItems.join(', ')}. The final image should be cohesive and visually appealing.";

    try {
      debugPrint("Simulating API call for: $prompt");
      await Future.delayed(const Duration(seconds: 3));
      final placeholderImage =
          "https://rukminim2.flixcart.com/image/612/612/xif0q/t-shirt/r/m/z/m-ts-251-r-blue-urbano-fashion-original-imagj54wz6e44v9x.jpeg?q=70";

      setState(() {
        _generatedImageUrl = placeholderImage;
        provider.clearSelected();
      });
    } catch (e) {
      debugPrint("Error generating image: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to generate outfit. Please try again.'),
        ),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<OutfitProvider>();
    final currentCategory = provider.category;
    final items = categoryItems[currentCategory] ?? const [];
    final contentOpacity = _isLoading || _generatedImageUrl != null ? 0.0 : 1.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Outfit Builder',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list_sharp),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          AnimatedOpacity(
            opacity: contentOpacity,
            duration: const Duration(milliseconds: 300),
            child: IgnorePointer(
              ignoring: _isLoading || _generatedImageUrl != null,
              child: _CategoryStrip(
                categories: categoryItems.keys.toList(),
                active: currentCategory,
                onTap: (c) => provider.changeCategory(c),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: AspectRatio(
                aspectRatio: 1.2,
                child: Stack(
                  children: [
                    AnimatedOpacity(
                      opacity: _generatedImageUrl == null ? 1.0 : 0.0,
                      duration: const Duration(milliseconds: 300),
                      child: _OutfitOrbit(
                        key: _circleKey,
                        items: provider.selectedUrls,
                        onRemove: (url) => provider.removeItem(url),
                        showGenerateButton: provider.canGenerateOutfit,
                        onGenerate: _generateOutfit,
                      ),
                    ),
                    if (_isLoading)
                      const Center(child: CircularProgressIndicator()),
                    if (_generatedImageUrl != null)
                      Positioned.fill(
                        child: Center(
                          child: AnimatedScale(
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.easeOutBack,
                            scale: _generatedImageUrl != null ? 1.0 : 0.0,
                            child: AnimatedOpacity(
                              duration: const Duration(milliseconds: 500),
                              opacity: _generatedImageUrl != null ? 1.0 : 0.0,
                              child: Container(
                                width: double.infinity,
                                height: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  image: DecorationImage(
                                    image: NetworkImage(_generatedImageUrl!),
                                    fit: BoxFit.cover,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius: 20,
                                      offset: const Offset(0, 10),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: AnimatedOpacity(
              opacity: contentOpacity,
              duration: const Duration(milliseconds: 300),
              child: IgnorePointer(
                ignoring: _isLoading || _generatedImageUrl != null,
                child: GridView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1,
                  ),
                  itemCount: items.length,
                  itemBuilder: (ctx, i) {
                    final url = items[i];
                    final selected = provider.isSelected(url);
                    return Builder(
                      builder: (gridTileContext) {
                        return _GridTile(
                          imageUrl: url,
                          selected: selected,
                          onTap: () => _flyToCenter(
                            tileContext: gridTileContext,
                            imageUrl: url,
                            category: currentCategory,
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// -------------------- WIDGETS --------------------

class _CategoryStrip extends StatelessWidget {
  final List<String> categories;
  final String active;
  final ValueChanged<String> onTap;

  const _CategoryStrip({
    required this.categories,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, i) {
          final c = categories[i];
          final isActive = c == active;
          return GestureDetector(
            onTap: () => onTap(c),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isActive ? const Color(0xFF6E56CF) : Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: isActive ? const Color(0xFF6E56CF) : Colors.black12,
                ),
                boxShadow: isActive
                    ? [
                        BoxShadow(
                          color: const Color(0xFF6E56CF).withOpacity(.25),
                          blurRadius: 14,
                          offset: const Offset(0, 6),
                        ),
                      ]
                    : null,
              ),
              child: Text(
                c,
                style: TextStyle(
                  color: isActive ? Colors.white : Colors.black87,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _GridTile extends StatelessWidget {
  final String imageUrl;
  final bool selected;
  final VoidCallback onTap;

  const _GridTile({
    required this.imageUrl,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Stack(
        children: [
          Positioned.fill(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  image: NetworkImage(imageUrl),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.07),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
                border: Border.all(
                  color: selected ? Colors.green : Colors.transparent,
                  width: 3,
                ),
              ),
            ),
          ),
          if (selected)
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(4),
                child: const Icon(Icons.check, size: 16, color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }
}

class _OutfitOrbit extends StatelessWidget {
  final List<String> items;
  final ValueChanged<String> onRemove;
  final bool showGenerateButton;
  final VoidCallback onGenerate;

  const _OutfitOrbit({
    super.key,
    required this.items,
    required this.onRemove,
    required this.showGenerateButton,
    required this.onGenerate,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest;
        final cx = size.width / 2;
        final cy = size.height / 2;

        final orbitRadius = size.shortestSide * 0.35;
        final avatarRadius = size.shortestSide * 0.22;
        final thumbSize = size.shortestSide * 0.18;

        final n = items.length;
        final itemCount = n.clamp(0, 10);

        return Stack(
          alignment: Alignment.center,
          children: [
            GestureDetector(
              onTap: showGenerateButton ? onGenerate : null,
              child: Container(
                width: avatarRadius * 2,
                height: avatarRadius * 2,
                decoration: BoxDecoration(
                  color: showGenerateButton ? Color(0xFF6E56CF) : Colors.white,
                  borderRadius: BorderRadius.circular((avatarRadius * 2) / 2),
                  border: Border.all(color: Colors.black12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(.06),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Center(
                  child: showGenerateButton
                      ? Text(
                          'Generate\nOutfit ✨',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        )
                      : Icon(Icons.person, size: 48, color: Colors.black26),
                ),
              ),
            ),

            ...List.generate(itemCount, (i) {
              final angle = (2 * pi / itemCount) * i - pi / 2;
              final x = cx + orbitRadius * cos(angle) - thumbSize / 2;
              final y = cy + orbitRadius * sin(angle) - thumbSize / 2;
              final url = items[i];

              return AnimatedPositioned(
                key: ValueKey(url),
                duration: const Duration(milliseconds: 420),
                curve: Curves.easeOutBack,
                left: x,
                top: y,
                child: GestureDetector(
                  onTap: () => onRemove(url),
                  child: AnimatedScale(
                    duration: const Duration(milliseconds: 250),
                    scale: 1.0,
                    child: Container(
                      width: thumbSize,
                      height: thumbSize,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white, width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(.10),
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                        ],
                        image: DecorationImage(
                          image: NetworkImage(url),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),

            AnimatedOpacity(
              opacity: 0.0,
              duration: const Duration(milliseconds: 300),
              child: Align(
                alignment: const Alignment(0, 0.9),
                child: ElevatedButton(
                  onPressed: onGenerate,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6E56CF),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 4,
                  ),
                  child: const Text(
                    'Generate Outfit ✨',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _FlyingImage extends StatefulWidget {
  final String imageUrl;
  final Rect startRect;
  final Offset endCenter;
  final Duration duration;
  final Curve curve;
  final VoidCallback onAnimationComplete;

  const _FlyingImage({
    required this.imageUrl,
    required this.startRect,
    required this.endCenter,
    required this.duration,
    required this.curve,
    required this.onAnimationComplete,
  });

  @override
  State<_FlyingImage> createState() => _FlyingImageState();
}

class _FlyingImageState extends State<_FlyingImage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _t;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _t = CurvedAnimation(parent: _controller, curve: widget.curve);

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onAnimationComplete();
      }
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Offset _arc(Offset p0, Offset p1, double t) {
    final mid = (p0 + p1) / 2;
    final control = Offset(mid.dx, mid.dy - 120);
    final a = pow(1 - t, 2) as double;
    final b = 2 * (1 - t) * t;
    final c = pow(t, 2) as double;
    return Offset(
      a * p0.dx + b * control.dx + c * p1.dx,
      a * p0.dy + b * control.dy + c * p1.dy,
    );
  }

  @override
  Widget build(BuildContext context) {
    final startCenter = widget.startRect.center;
    final startSize = widget.startRect.size;

    return AnimatedBuilder(
      animation: _t,
      builder: (_, __) {
        final pos = _arc(startCenter, widget.endCenter, _t.value);
        final w = lerpDouble(startSize.width, 80, _t.value)!;
        final h = lerpDouble(startSize.height, 80, _t.value)!;

        return Positioned(
          left: pos.dx - w / 2,
          top: pos.dy - h / 2,
          child: Opacity(
            opacity: 0.9,
            child: Container(
              width: w,
              height: h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  image: NetworkImage(widget.imageUrl),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.18),
                    blurRadius: 18,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

double? lerpDouble(num a, num b, double t) => a + (b - a) * t;
