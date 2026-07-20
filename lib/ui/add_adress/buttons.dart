import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:pharmacy_application/helper/sizes.dart';

class Buttons extends StatefulWidget {
  const Buttons({super.key});

  @override
  State<Buttons> createState() => _ButtonsState();
}

class _ButtonsState extends State<Buttons> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: CustomSizes.customW(context) * 0.05,
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton(
            style: ButtonStyle(
              minimumSize: WidgetStateProperty.all<Size?>(
                Size(
                  CustomSizes.customW(context) * 0.4,
                  CustomSizes.customW(context) * .01,
                ),
              ),
              shape: WidgetStateProperty.all<RoundedRectangleBorder?>(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              side: WidgetStateProperty.all<BorderSide>(
                BorderSide(color: Color(0xff22B935)),
              ),
            ),
            onPressed: () {
              Navigator.pushNamed(context, '/add_address_true');
            },
            child: Text(
              'Add'.tr,
              style: TextStyle(
                fontSize: 14,

                fontWeight: FontWeight.w400,
                color: Color(0xff22B935),
              ),
            ),
          ),
          TextButton(
            style: ButtonStyle(
              minimumSize: WidgetStateProperty.all<Size?>(
                Size(
                  CustomSizes.customW(context) * 0.4,
                  CustomSizes.customW(context) * .01,
                ),
              ),
              shape: WidgetStateProperty.all<RoundedRectangleBorder?>(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              side: WidgetStateProperty.all<BorderSide>(
                BorderSide(color: Color(0xffC8230D)),
              ),
            ),
            onPressed: () {},
            child: Text(
              'Delete'.tr,
              style: TextStyle(
                fontSize: 14,

                fontWeight: FontWeight.w400,
                color: Color(0xffC8230D),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
