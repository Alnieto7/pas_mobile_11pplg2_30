import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final TextEditingController textEditingController;
  final String labelText;
  final TextInputType keyboardType;
  final InputDecoration inputDecoration;
  final IconData? icon; // <- optional icon
  final bool obscureText;
  final Widget? suffixIcon;

  const MyTextField({
    super.key,
    required this.textEditingController,
    required this.labelText,
    required this.inputDecoration,
    this.obscureText = false,
    this.suffixIcon,
    this.keyboardType = TextInputType.text, // default teks
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: TextField(
        controller: textEditingController,
        obscureText: obscureText,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: labelText,
          labelStyle: const TextStyle(fontSize: 16),
          suffixIcon: suffixIcon,
          prefixIcon:
              icon != null
                  ? Icon(icon, color: Colors.blue)
                  : null, // ikon jika ada
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.grey, width: 1.2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.blue, width: 2),
          ),
        ),
      ),
    );
  }
}
