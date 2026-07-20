import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';

class CustomTextButton extends StatelessWidget {
  final String text;
  final Color textColor;
  final double textfontSize;
  final FontWeight textfontWeight;
  final double sizeWidth;
  final double sizeHight;
  final Color buttonColor;
  final double borderRadius;
  final void Function() onPressed;
  const CustomTextButton({
    super.key,
    required this.text,
    required this.textColor,
    required this.textfontSize,
    required this.textfontWeight,
    required this.sizeWidth,
    required this.sizeHight,
    required this.buttonColor,
    required this.borderRadius,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: textfontSize,
          fontWeight: textfontWeight,
        ),
      ),
      style: ButtonStyle(
        fixedSize: WidgetStateProperty.all<Size>(Size(sizeWidth, sizeHight)),
        backgroundColor: WidgetStateProperty.all<Color>(buttonColor),
        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
      ),
    );
  }
}
