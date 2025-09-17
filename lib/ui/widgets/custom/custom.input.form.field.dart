import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomInputFormField extends StatelessWidget {
  final String hint;
  final TextEditingController controller;
  final IconData icon;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final bool obscureText;
  final bool enabled;
  final FocusNode? focusNode;
  final int? maxLength;
  final TextStyle? style;
  final TextStyle? hintStyle;
  final TextStyle? labelStyle;

  const CustomInputFormField({
    super.key,
    required this.hint,
    required this.controller,
    required this.icon,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.obscureText = false,
    this.enabled = true,
    this.focusNode,
    this.maxLength,
    this.style,
    this.hintStyle,
    this.labelStyle,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      keyboardType: keyboardType,
      validator: validator,
      obscureText: obscureText,
      enabled: enabled,
      maxLength: maxLength,
      maxLengthEnforcement: MaxLengthEnforcement.enforced,
      buildCounter:
          (_, {required currentLength, required isFocused, maxLength}) => null,
      style:
          style ??
          const TextStyle(
            fontSize: 14,
            fontFamily: "PlaywriteUSModern",
            fontWeight: FontWeight.w400,
            color: Colors.black,
          ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle:
            hintStyle ??
            const TextStyle(
              fontSize: 14,
              fontFamily: "PlaywriteUSModern",
              fontWeight: FontWeight.w400,
              color: Colors.black54,
            ),
        labelStyle:
            labelStyle ??
            const TextStyle(
              fontSize: 14,
              fontFamily: "PlaywriteUSModern",
              fontWeight: FontWeight.w400,
              color: Colors.black,
            ),
        prefixIcon: Icon(icon, color: Colors.black54),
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
