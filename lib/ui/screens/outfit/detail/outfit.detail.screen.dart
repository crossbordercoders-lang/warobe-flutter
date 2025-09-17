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
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => AutoRouter.of(context).maybePop(),
        ),
        iconTheme: IconThemeData(color: Colors.black),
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
              const SizedBox(height: 20),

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
