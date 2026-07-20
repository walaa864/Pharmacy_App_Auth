import 'package:flutter/material.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';

class CustomTextFormField extends StatelessWidget {
  final TextInputType keyboardType;
  final String hintText;
  final Color hintTextColor;

  final Color borderSideColor;

  final double rad;
  final Widget? suffixIcon;
  final bool? isDenese;
  final Color? fillColor;
  final Widget? prefixIcon;
  final TextEditingController? controller;
  const CustomTextFormField({
    super.key,
    required this.keyboardType,
    required this.hintText,
    required this.hintTextColor,

    required this.borderSideColor,
    this.controller,

    this.rad = 8,
    this.suffixIcon,
    this.isDenese,
    this.fillColor,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        fillColor: PrimaryColor().secondaryColor,
        filled: true,
        isDense: isDenese,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(rad),
          borderSide: BorderSide(color: borderSideColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(rad),
          borderSide: BorderSide(color: borderSideColor),
        ),
        hintText: hintText,
        hintStyle: TextStyle(
          color: hintTextColor,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),

        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        border: OutlineInputBorder(
          borderSide: BorderSide(width: 1.5, color: borderSideColor),
          borderRadius: BorderRadius.circular(rad),
        ),
      ),
    );
  }
}
