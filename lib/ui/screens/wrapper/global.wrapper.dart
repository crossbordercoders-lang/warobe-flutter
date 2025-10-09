import 'package:flutter/material.dart';

class GlobalWrapper extends StatelessWidget {
  final Widget child;

  const GlobalWrapper({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child, // The current screen
        Positioned(
          bottom: 88,
          left: 20,
          child: ValueListenableBuilder<String>(
            valueListenable: FloatingTextController.textNotifier,
            builder: (_, value, _) => !value.isNotEmpty
                ? Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      value,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                : SizedBox.shrink(),
          ),
        ),
      ],
    );
  }
}

class FloatingTextController {
  static final ValueNotifier<String> textNotifier = ValueNotifier<String>("");
}
