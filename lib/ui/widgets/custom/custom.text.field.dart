import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final String hint;
  final String? value;
  final bool? enabled;
  final bool? readOnly;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final int? maxLines;
  final bool? filled;
  final Color? fillColor;

  const CustomTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.validator,
    this.value,
    this.enabled,
    this.readOnly,
    this.keyboardType = TextInputType.text,
    this.maxLines,
    this.filled,
    this.fillColor,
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
        TextFormField(
          controller: controller,
          validator: validator,
          enabled: enabled,
          readOnly: readOnly ?? false,
          style: const TextStyle(
            fontSize: 16,
            fontFamily: "PlaywriteUSModern",
            color: Colors.black87,
          ),
          decoration: InputDecoration(
            hintText: hint,
            labelText: value,
            hintStyle: const TextStyle(
              fontSize: 16,
              fontFamily: "PlaywriteUSModern",
              color: Colors.black54,
            ),
            labelStyle: const TextStyle(
              fontSize: 16,
              fontFamily: "PlaywriteUSModern",
              color: Colors.black87,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.grey, width: 1.5),
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 16,
              horizontal: 16,
            ),
            filled: filled,
            fillColor: fillColor,
          ),
          keyboardType: keyboardType,
          maxLines: maxLines,
        ),
      ],
    );
  }
}
