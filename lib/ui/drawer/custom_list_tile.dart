import 'package:flutter/material.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';

class CustomListTile extends StatelessWidget {
  const CustomListTile({
    super.key,
    required this.leftIcon,
    required this.text,
    this.ontap,
  });
  final IconData? leftIcon;
  final String text;
  final void Function()? ontap;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: ListTile(
        onTap: ontap,
        leading: Container(
          width: 25,
          height: 25,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            color: Color(0xff22B9351A),
          ),
          child: Center(
            child: Icon(leftIcon, size: 16, color: PrimaryColor().primeryColor),
          ),
        ),

        trailing: Icon(
          Icons.arrow_forward_ios,
          color: Color(0xff888787B2),
          size: 16,
        ),
        title: Text(
          text,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Color(0xff545454),
          ),
        ),
      ),
    );
  }
}
