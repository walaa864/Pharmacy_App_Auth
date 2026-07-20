import 'package:flutter/material.dart';

class CustomListTileWithoutLeading extends StatelessWidget {
  const CustomListTileWithoutLeading({
    super.key,
    required this.text,
    required this.onTap,
  });
  final String text;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: ListTile(
        onTap: onTap,
        title: Text(
          text,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Color(0xff545454),
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          color: Color(0xff888787B2),
          size: 16,
        ),
      ),
    );
  }
}
