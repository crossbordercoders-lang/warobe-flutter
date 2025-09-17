import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/models/item.dart';

class CustomDropdown extends StatelessWidget {
  final String label;
  final String hint;
  final BorderRadius borderRadius;
  final String placeholder;
  final List<Item> items;
  final Item? value;
  final ValueChanged<Item?> onChanged;

  const CustomDropdown({
    super.key,
    required this.label,
    required this.hint,
    required this.borderRadius,
    required this.placeholder,
    required this.items,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontFamily: "PlaywriteUSModern",
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<Item>(
          initialValue: value,
          hint: Text(
            hint,
            style: const TextStyle(
              fontSize: 16,
              fontFamily: "PlaywriteUSModern",
              color: Colors.black54,
            ),
          ),
          items: items
              .map(
                (e) => DropdownMenuItem<Item>(
                  value: e,
                  child: Text(
                    e.name ?? '',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      fontFamily: "PlaywriteUSModern",
                    ),
                  ),
                ),
              )
              .toList(),
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(
              fontSize: 16,
              fontFamily: "PlaywriteUSModern",
              color: Colors.black54,
            ),
            border: OutlineInputBorder(borderRadius: borderRadius),
            enabledBorder: OutlineInputBorder(
              borderRadius: borderRadius,
              borderSide: BorderSide(color: Colors.grey.shade400),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: borderRadius,
              borderSide: const BorderSide(color: Colors.grey, width: 1.5),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
          ),
          validator: (value) {
            if (value == null) return 'Category should not be blank';
            return null;
          },
        ),
      ],
    );
  }
}
