import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/data/models/outfit.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/dislike.sheet.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/outfit.result.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/dot.background.painter.dart';

@RoutePage()
class OutfitResultScreen extends StatelessWidget {
  final Outfit? data;

  const OutfitResultScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return OutfitResultViewModel.buildWithProvider(
      builder: (_, _) {
        return _Outfit(data: data);
      },
      outfit: data,
    );
  }
}

class _Outfit extends StatefulWidget {
  final Outfit? data;

  const _Outfit({required this.data});

  @override
  State<_Outfit> createState() => _OutfitState();
}

class _OutfitState extends State<_Outfit> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<double> _fade;

  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _scale = Tween<double>(
      begin: 0.95,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    Timer(const Duration(milliseconds: 500), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    if (widget.data != null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    OutfitResultViewModel model = OutfitResultViewModel.provide(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F8),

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
          'Your Outfit',
          style: TextStyle(
            fontSize: 20.0,
            color: Color(0xFF3B2E2E),
            fontWeight: FontWeight.normal,
            fontFamily: 'PlaywriteUSTrad',
          ),
        ),
      ),
      body: CustomPaint(
        painter: DotBackgroundPainter(),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Expanded(
                  flex: 6,
                  child: FadeTransition(
                    opacity: _fade,
                    child: ScaleTransition(
                      scale: _scale,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.network(
                          model.outfit?.ai?.original ?? '',
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                        // child: Expanded(
                        //   child: PhotoView(
                        //     imageProvider: NetworkImage(
                        //       model.outfit!.ai!.original!,
                        //     ),
                        //     backgroundDecoration: const BoxDecoration(
                        //       color: Color(0xFFF0F0F8),
                        //     ),
                        //     initialScale: PhotoViewComputedScale.contained,
                        //   ),
                        // ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // "What you think?" text
                const Text(
                  "What you think?",
                  style: TextStyle(
                    fontSize: 24,
                    fontFamily: "PlaywriteUSModern",
                    fontWeight: FontWeight.normal,
                    color: Color(0xFF38312B),
                  ),
                ),

                const SizedBox(height: 24),

                // Buttons row
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Dislike button
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            showFeedbackSheet(
                              context,
                              (reason) => model.dislikeOutfit(context, reason),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFE8EBF0),
                            foregroundColor: Colors.black87,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 16,
                            ),
                            elevation: 3,
                          ),
                          icon: Icon(
                            MdiIcons.heartBroken,
                            color: Colors.black54,
                          ),
                          label: const Text(
                            "tell us why",
                            style: TextStyle(
                              fontFamily: "PlaywriteUSModern",
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Save button
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            model.navigateToDetail(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFF9D885),
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 16,
                            ),
                            elevation: 3,
                          ),
                          icon: Icon(MdiIcons.heart, color: Colors.black87),
                          label: const Text(
                            "Save",
                            style: TextStyle(
                              fontFamily: "PlaywriteUSModern",
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Credit balance
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: Colors.grey.shade300, width: 1),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.credit_card,
                        color: Colors.pinkAccent,
                        size: 18,
                      ),
                      SizedBox(width: 6),
                      Text(
                        "Credit Balance: ${model.user?.credits}",
                        style: TextStyle(
                          fontFamily: "PlaywriteUSModern",
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void showFeedbackSheet(
    BuildContext context,
    Function(String reason) callback,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useRootNavigator: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      backgroundColor: Colors.white,
      builder: (context) {
        return DislikeSheetViewModel.buildWithProvider(
          builder: (_, _) {
            return Consumer<DislikeSheetViewModel>(
              builder: (context, model, _) {
                return Padding(
                  padding: EdgeInsets.only(
                    left: 20,
                    right: 20,
                    top: 20,
                    bottom: MediaQuery.of(context).viewInsets.bottom + 32,
                  ),
                  child: Form(
                    key: model.formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Small drag handle
                        Container(
                          width: 40,
                          height: 4,
                          margin: const EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade400,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),

                        // Title
                        const Text(
                          "Why didn’t you like this outfit?",
                          style: TextStyle(
                            fontSize: 18,
                            fontFamily: "PlaywriteUSModern",
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),

                        // Dropdown
                        DropdownButtonFormField<String>(
                          decoration: InputDecoration(
                            hintStyle: const TextStyle(
                              fontSize: 16,
                              fontFamily: "PlaywriteUSModern",
                              color: Colors.black54,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: Colors.grey.shade400,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(12),
                              ),
                              borderSide: BorderSide(
                                color: Colors.grey,
                                width: 1.5,
                              ),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 12,
                            ),
                          ),
                          hint: const Text(
                            'Reason for dislike',
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: "PlaywriteUSModern",
                              color: Colors.black54,
                            ),
                          ),
                          items: model.reasons
                              .map(
                                (e) => DropdownMenuItem(
                                  value: e.key,
                                  child: Text(
                                    e.value,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: "PlaywriteUSModern",
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (value) {
                            model.updateReason(value);
                          },
                          validator: (value) {
                            if (value == null) {
                              return 'Choose reason for dislike';
                            }
                            return null;
                          },
                        ),

                        if (model.selectedReason == 'other')
                          const SizedBox(height: 12),

                        if (model.selectedReason == 'other')
                          TextFormField(
                            controller: model.notesController,
                            maxLines: 3,
                            decoration: InputDecoration(
                              hintText: "Optional notes",
                              hintStyle: const TextStyle(
                                fontSize: 16,
                                fontFamily: "PlaywriteUSModern",
                                color: Colors.black54,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: Colors.grey.shade400,
                                ),
                              ),
                              focusedBorder: const OutlineInputBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(12),
                                ),
                                borderSide: BorderSide(
                                  color: Colors.grey,
                                  width: 1.5,
                                ),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 12,
                              ),
                            ),
                          ),

                        const SizedBox(height: 20),

                        // Submit button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 3,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 14,
                              ),
                            ),
                            onPressed: () {
                              if (model.formKey.currentState!.validate()) {
                                Navigator.pop(context);

                                var value = '';
                                if (model.selectedReason == 'other') {
                                  value = model.notesController.text.isNotEmpty
                                      ? model.notesController.text
                                      : model.reasons
                                            .firstWhere(
                                              (element) =>
                                                  element.key ==
                                                  model.selectedReason,
                                            )
                                            .value;
                                } else {
                                  value = model.reasons
                                      .firstWhere(
                                        (element) =>
                                            element.key == model.selectedReason,
                                      )
                                      .value;
                                }

                                callback.call(value);
                              }
                            },
                            child: const Text(
                              "Submit Feedback 🚀",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontFamily: "PlaywriteUSModern",
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
