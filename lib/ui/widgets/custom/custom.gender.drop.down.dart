import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/data/resources/enums/gender.dart';

class CustomGenderDropdown extends StatelessWidget {
  final String label;
  final List<Gender> items;
  final Gender? value;
  final void Function(Gender?) onChanged;

  const CustomGenderDropdown({
    super.key,
    required this.label,
    required this.items,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<Gender>(
      initialValue: value,
      onChanged: onChanged,
      items: items
          .map(
            (e) => DropdownMenuItem(
              value: e,
              child: Text(
                e.label,
                style: const TextStyle(
                  fontSize: 14,
                  fontFamily: "PlaywriteUSModern",
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                ),
              ),
            ),
          )
          .toList(),
      validator: (v) => v == null ? "$label required" : null,
      style: const TextStyle(
        fontSize: 14,
        fontFamily: "PlaywriteUSModern",
        fontWeight: FontWeight.w400,
        color: Colors.black,
      ),
      decoration: InputDecoration(
        hintText: label,
        hintStyle: const TextStyle(
          fontSize: 14,
          fontFamily: "PlaywriteUSModern",
          fontWeight: FontWeight.w400,
          color: Colors.black54,
        ),
        labelStyle: const TextStyle(
          fontSize: 14,
          fontFamily: "PlaywriteUSModern",
          fontWeight: FontWeight.w400,
          color: Colors.black,
        ),
        prefixIcon: const Icon(Icons.wc, color: Colors.black54),
        filled: true,
        fillColor: Colors.white,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
        errorText: "", // Always reserve space for error
      ),
    );
  }
}
