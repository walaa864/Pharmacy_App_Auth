import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/add_adress/custom_check_box.dart';
import 'package:pharmacy_application/ui/add_adress/model_provider_add_address/provider_post_add_address.dart';
import 'package:pharmacy_application/ui/add_adress/model_provider_get/provider_get_address.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:provider/provider.dart';

class CustomCardAdderss extends StatelessWidget {
  const CustomCardAdderss({
    super.key,

    required this.behinedIconName,
    required this.text,
    required this.textPhone,
    required this.id,
    required this.isDefault,
  });

  final String behinedIconName;
  final String text;
  final String textPhone;
  final int id;
  final bool isDefault;

  @override
  Widget build(BuildContext context) {
    // final addAddressProvider = Provider.of<ProviderPostAddAddress>(context);
    // final getAddressProvider = Provider.of<ProviderGetAddress>(context);
    IconData getAddressIcon(String type) {
      switch (type.toLowerCase()) {
        case "home":
          return Icons.home_filled;

        case "office":
          return Icons.work;

        default:
          return Icons.location_on;
      }
    }

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: Color(0xffD5D5D5)),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: CustomSizes.customW(context) * 0.03,
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  getAddressIcon(behinedIconName),
                  color: PrimaryColor().primeryColor,
                ),
                SizedBox(width: CustomSizes.customW(context) * .02),
                Text(
                  behinedIconName,
                  style: TextStyle(
                    color: Color(0xff1B1833),
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Spacer(),
                //SizedBox(width: CustomSizes.customW(context) * .47),
                CustomCheckBox(addressId: id, isDefault: isDefault),
              ],
            ),
            Text(
              text,
              style: TextStyle(
                color: Color(0xff888787),
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: CustomSizes.customH(context) * .01),
            Text(
              textPhone,
              style: TextStyle(
                color: Color(0xff888787),
                fontSize: 11,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: CustomSizes.customH(context) * .01),
          ],
        ),
      ),
    );
  }
}
