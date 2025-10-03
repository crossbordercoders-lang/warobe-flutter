import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/outfit.sheet.list.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/dot.background.painter.dart';

class SavedOutfitsSheet extends StatelessWidget {
  const SavedOutfitsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return OutfitSheetListViewModel.buildWithProvider(
      builder: (_, _) {
        return _SavedOutfitsSheetState();
      },
      closet: null,
    );
  }
}

class _SavedOutfitsSheetState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return DraggableScrollableSheet(
      snap: true,
      initialChildSize: (size.height * 0.1) / size.height,
      minChildSize: (size.height * 0.1) / size.height,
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
                    ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      primary: false,
                      controller: scrollController,
                      padding: const EdgeInsets.all(12),
                      itemCount: 20,
                      itemBuilder: (_, index) {
                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text("Outfit ${index + 1}"),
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
