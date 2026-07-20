import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';

class CustomRadio extends StatefulWidget {
  const CustomRadio({super.key});

  @override
  State<CustomRadio> createState() => _CustomRadioState();
}

class _CustomRadioState extends State<CustomRadio> {
  int get selectedValue => Get.locale?.languageCode == 'ar' ? 1 : 2;

  void changeLanguage(int value) {
    if (value == 1) {
      Get.updateLocale(const Locale("ar"));
    } else {
      Get.updateLocale(const Locale("en"));
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: CustomSizes.customW(context) * .03,
      ),
      child: Column(
        children: [
          SizedBox(height: CustomSizes.customH(context) * .05),
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
              side: BorderSide(color: Color(0xff888787)),
            ),
            color: Color(0xff22B93508),
            child: RadioListTile<int>(
              contentPadding: EdgeInsets.symmetric(
                horizontal: CustomSizes.customW(context) * 0.02,
              ),
              controlAffinity: ListTileControlAffinity.trailing,
              fillColor: WidgetStateProperty.all(PrimaryColor().primeryColor),
              value: 1,
              groupValue: selectedValue,
              title: Text(
                'Arabic'.tr,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff525252),
                ),
              ),
              onChanged: (value) => changeLanguage(value!),
            ),
          ),
          SizedBox(height: CustomSizes.customH(context) * .005),
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
              side: BorderSide(color: Color(0xff888787)),
            ),
            color: Color(0xff22B93508),
            child: RadioListTile<int>(
              contentPadding: EdgeInsets.symmetric(
                horizontal: CustomSizes.customW(context) * 0.02,
              ),
              controlAffinity: ListTileControlAffinity.trailing,
              fillColor: WidgetStateProperty.all(PrimaryColor().primeryColor),
              value: 2,
              groupValue: selectedValue,
              title: Text(
                'English'.tr,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff525252),
                ),
              ),
              onChanged: (value) => changeLanguage(value!),
            ),
          ),
        ],
      ),
    );
  }
}
