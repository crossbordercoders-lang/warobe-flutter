import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phone_form_field/phone_form_field.dart';

class CustomPhoneFormField extends StatelessWidget {
  final FormFieldValidator<PhoneNumber>? validator;
  final PhoneNumber? initialValue;
  final ValueChanged<PhoneNumber>? onChanged;
  final bool? enabled;
  final String hint;

  const CustomPhoneFormField({
    super.key,
    this.validator,
    this.initialValue,
    this.onChanged,
    this.enabled = true,
    this.hint = 'Mobile Number',
  });

  @override
  Widget build(BuildContext context) {
    return PhoneFormField(
      validator: validator,
      initialValue: initialValue,
      onChanged: onChanged,
      enabled: enabled ?? true,
      countrySelectorNavigator: const CountrySelectorNavigator.dialog(),
      isCountrySelectionEnabled: true,
      isCountryButtonPersistent: true,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      style: const TextStyle(
        fontSize: 12,
        fontFamily: "PlaywriteUSModern",
        fontWeight: FontWeight.w400,
        color: Colors.black,
      ),
      decoration: InputDecoration(
        isDense: true,
        fillColor: Colors.white,
        filled: true,
        errorText: '',
        hintText: hint,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
        hintStyle: const TextStyle(
          fontSize: 12,
          fontFamily: "PlaywriteUSModern",
          fontWeight: FontWeight.w400,
          color: Colors.black54,
        ),
        labelStyle: const TextStyle(
          fontSize: 12,
          fontFamily: "PlaywriteUSModern",
          fontWeight: FontWeight.w400,
          color: Colors.black,
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 16,
        ),
      ),
    );
  }
}
