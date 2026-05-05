import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final TextInputType keyboardType;
  final String hintText;
  final Color hintTextColor;
  final IconData icon;
  final Color iconColor;
  const CustomTextFormField({
    super.key,
    required this.keyboardType,
    required this.hintText,
    required this.hintTextColor,
    required this.iconColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: keyboardType,
      decoration: InputDecoration(
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Color(0xff898888)),
        ),
        hintText: hintText,
        hintStyle: TextStyle(
          color: hintTextColor,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),

        suffixIcon: Icon(icon, size: 24, color: iconColor),
        border: OutlineInputBorder(
          borderSide: BorderSide(width: 1.5, color: hintTextColor),
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
