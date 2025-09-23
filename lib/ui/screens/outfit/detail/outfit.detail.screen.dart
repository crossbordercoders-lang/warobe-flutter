import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/models/outfit.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/outfit.detail.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/custom.text.field.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/dot.background.painter.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/select.chip.multiple.closet.dart';

@RoutePage()
class OutfitDetailScreen extends StatelessWidget {
  const OutfitDetailScreen({super.key, required this.outfit});

  final Outfit outfit;

  @override
  Widget build(BuildContext context) {
    return OutfitDetailViewModel.buildWithProvider(
      builder: (_, _) {
        return _OutfitDetail();
      },
      outfit: outfit,
    );
  }
}

class _OutfitDetail extends StatelessWidget {
  const _OutfitDetail();

  @override
  Widget build(BuildContext context) {
    OutfitDetailViewModel model = OutfitDetailViewModel.provide(context);

    return Scaffold(
      backgroundColor: const Color(0xFFFDF9F7),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black87),
        centerTitle: true,
        title: const Text(
          "Outfit Details",
          style: TextStyle(
            fontSize: 20.0,
            color: Color(0xFF3B2E2E),
            fontWeight: FontWeight.normal,
            fontFamily: 'PlaywriteUSTrad',
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () => model.confirmDeleteOutfit(context),
            ),
          ),
        ],
      ),

      body: CustomPaint(
        painter: DotBackgroundPainter(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Hero(
                tag: 'outfit-picture-${model.outfit?.id}',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    model.outfit?.ai?.original ?? '',
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              if (model.outfit?.wardrobeItems?.isNotEmpty == true) ...{
                Divider(),

                const SizedBox(height: 16),

                Align(
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    "Items in this Outfit",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      fontFamily: "PlaywriteUSModern",
                      color: Color(0xFF171511),
                    ),
                  ),
                ),

                GridView.builder(
                  itemCount: model.outfit?.wardrobeItems?.length ?? 0,
                  padding: EdgeInsets.symmetric(horizontal: 0, vertical: 20),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 1,
                  ),
                  itemBuilder: (context, index) {
                    final item = model.outfit!.wardrobeItems![index];

                    return InkWell(
                      onTap: () => model.navigateToAddItemScreen(context, item),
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
                                    color: Colors.black.withValues(alpha: 0.08),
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
                                        (context, error, stackTrace) =>
                                            Image.asset(
                                              'assets/images/placeholder.png',
                                              fit: BoxFit.cover,
                                            ),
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
              },

              Divider(),

              const SizedBox(height: 16),

              /// Outfit Name
              CustomTextField(
                label: "Outfit Name",
                hint: "e.a. Formal",
                controller: model.outfitNameController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Outfit name should not be blank';
                  }
                  return null;
                },
                value: model.outfit?.name,
                enabled: false,
                readOnly: true,
              ),

              const SizedBox(height: 16),

              SelectChipMultiple(
                label: 'Seasons',
                items: model.sessions
                    .map((e) => ChipItem(e.id!, e.name ?? ''))
                    .toList(),
                selectedValues: model.selectedSessions,
                addChipItem: (value) => model.toggleSessions(value),
                removeChipItem: (value) => model.toggleSessions(value),
              ),

              const SizedBox(height: 16),

              SelectChipMultiple(
                label: 'Occasions',
                items: model.occasions
                    .map((e) => ChipItem(e.id!, e.name ?? ''))
                    .toList(),
                selectedValues: model.selectedOccasions,
                addChipItem: (value) => model.toggleOccasions(value),
                removeChipItem: (value) => model.toggleOccasions(value),
              ),

              const SizedBox(height: 16),

              SelectChipMultiple(
                label: 'Wardrobes',
                items: model.closets
                    .map((e) => ChipItem(e.id!, e.name ?? ''))
                    .toList(),
                selectedValues: model.selectedClosets,
                addChipItem: (value) => model.toggleClosers(value),
                removeChipItem: (value) => model.toggleClosers(value),
              ),

              const SizedBox(height: 16),

              /// Save Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFDBA74),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    minimumSize: Size.fromRadius(24),
                    elevation: 3,
                  ),
                  onPressed: () => model.likeOutfit(context),
                  child: const Text(
                    "Update",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontFamily: "PlaywriteUSModern",
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
