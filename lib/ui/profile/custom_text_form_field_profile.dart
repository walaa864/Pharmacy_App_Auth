import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:pharmacy_application/helper/sizes.dart';

class CustomTextFormFieldProfile extends StatelessWidget {
  const CustomTextFormFieldProfile({
    super.key,
    required this.fieldName,
    required this.hintText,
    this.keyboardType,
    required this.enabled,
    this.controller,
  });
  final String fieldName;
  final String hintText;
  final TextInputType? keyboardType;
  final bool enabled;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: CustomSizes.customW(context) * 0.05,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            fieldName.tr,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: Color(0xff0A1624),
            ),
          ),
          SizedBox(height: CustomSizes.customH(context) * 0.008),

          Card(
            child: TextFormField(
              controller: controller,
              enabled: enabled,
              keyboardType: keyboardType,
              decoration: InputDecoration(
                disabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xff22B93526)),
                  borderRadius: BorderRadius.circular(10),
                ),
                hintText: hintText,
                hintStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff535353BD),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xff22B93526)),
                  borderRadius: BorderRadius.circular(10),
                ),
                fillColor: Color(0xff22B93526),
                filled: true,
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xff22B93526)),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          SizedBox(height: CustomSizes.customH(context) * 0.008),
        ],
      ),
    );
  }
}
