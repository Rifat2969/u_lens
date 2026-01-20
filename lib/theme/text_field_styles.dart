import 'package:flutter/material.dart';

class TextFieldStyles {
  static InputDecoration emailField({String? labelText}) => InputDecoration(
    labelText: labelText ?? 'Email',
    labelStyle: TextStyle(
      color: const Color(0xFF48484A),
      fontSize: 14,
      fontFamily: 'Fustat',
      fontWeight: FontWeight.w500,
      height: 1.50,
    ),

    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
      borderSide: BorderSide(width: 1, color: const Color(0xFF1F36C7)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
      borderSide: const BorderSide(width: 1, color: Color(0xFF1F36C7)),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
      borderSide: BorderSide(width: 1, color: const Color(0xFF1F36C7)),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
      borderSide: BorderSide(width: 1, color: const Color(0xFF1F36C7)),
    ),
  );

  static InputDecoration passwordField({String? labelText}) => InputDecoration(
    labelText: labelText ?? 'Password',
    labelStyle: TextStyle(
      color: const Color(0xFF48484A),
      fontSize: 14,
      fontFamily: 'Fustat',
      fontWeight: FontWeight.w500,
      height: 1.50,
    ),
    border: OutlineInputBorder(borderSide: const BorderSide(color: Colors.black, width: 2)),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
      borderSide: BorderSide(width: 1, color: const Color(0xFF1F36C7)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
      borderSide: const BorderSide(width: 1, color: Color(0xFF1F36C7)),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
      borderSide: BorderSide(width: 1, color: const Color(0xFF1F36C7)),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
      borderSide: BorderSide(width: 1, color: const Color(0xFF1F36C7)),
    ),
  );

  static InputDecoration normalField({String? labelText}) => InputDecoration(
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.grey, width: 1),
      borderRadius: BorderRadius.circular(12),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Colors.grey, width: 1),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Colors.black, width: 1),
    ),
  );
  // lib/theme/text_field_styles.dart
  static InputDecoration phoneField({String? labelText}) {
    return InputDecoration(
      labelText: labelText ?? "Phone Number",
      labelStyle: const TextStyle(color: Color(0xFF667085), fontSize: 16, fontWeight: FontWeight.w400),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFFEAECF0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFFEAECF0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFF1F36C7)),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.red),
      ),
    );
  }
}
