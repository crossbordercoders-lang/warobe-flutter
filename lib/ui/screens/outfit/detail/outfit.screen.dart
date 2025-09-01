import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:wardrobe_flutter/core/data/models/outfit.dart';

@RoutePage()
class OutfitScreen extends StatefulWidget {
  final Outfit? data;

  const OutfitScreen({super.key, required this.data});

  @override
  State<OutfitScreen> createState() => _OutfitScreenState();
}

class _OutfitScreenState extends State<OutfitScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();

    if (widget.data != null) {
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
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => AutoRouter.of(context).maybePop(),
        ),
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
      body: widget.data == null
          ? SizedBox.shrink()
          : Stack(
              children: [
                Positioned.fill(
                  child: widget.data?.ai?.original?.isNotEmpty == true
                      ? FadeTransition(
                          opacity: _fade,
                          child: ScaleTransition(
                            scale: _scale,
                            child: PhotoView(
                              imageProvider: NetworkImage(
                                widget.data!.ai!.original!,
                              ),
                              backgroundDecoration: const BoxDecoration(
                                color: Color(0xFFF0F0F8),
                              ),
                              initialScale: PhotoViewComputedScale.contained,
                            ),
                          ),
                        )
                      : const Center(
                          child: Text(
                            "No image available",
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                        ),
                ),
                if (widget.data?.name?.isNotEmpty == true)
                  Positioned(
                    bottom: 32,
                    left: 0,
                    right: 0,
                    child: FadeTransition(
                      opacity: _fade,
                      child: ScaleTransition(
                        scale: _scale,
                        child: Center(
                          child: Container(
                            color: Colors.white70,
                            padding: const EdgeInsets.symmetric(
                              vertical: 8,
                              horizontal: 16,
                            ),
                            child: Text(
                              widget.data?.name ?? '',
                              style: const TextStyle(
                                fontSize: 18,
                                color: Color(0xFF3B2E2E),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}
