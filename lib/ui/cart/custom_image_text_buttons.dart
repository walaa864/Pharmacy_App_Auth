import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';

import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/cart/provider_shopping_cart_complete.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:pharmacy_application/ui/custom_plus_minus_icon/custom_plus_minus_icon.dart';
import 'package:provider/provider.dart';

class CustomImageTextButtons extends StatelessWidget {
  const CustomImageTextButtons({
    super.key,
    this.iconData,
    this.iconColor,
    this.iconSize,
    required this.index,
    this.onTap,
  });
  final IconData? iconData;
  final Color? iconColor;
  final double? iconSize;
  final int index;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProviderShoppingCartComplete>(context);
    final providers = Provider.of<ProviderShoppingCartComplete>(context);
    return Container(
      height: CustomSizes.customH(context) * .05,
      decoration: BoxDecoration(
        color: Color(0xffF6F6F8),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: CustomSizes.customW(context) * .04,
          vertical: CustomSizes.customH(context) * 0.02,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  provider.myDatum!.data.items[index].name,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff0A1624),
                  ),
                ),
                Text(
                  'Cough syrup 100 ml'.tr,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Colors.black54,
                  ),
                ),
                Row(
                  children: [
                    Text(
                      "${provider.myDatum!.data.items[index].unitPrice} EL",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: PrimaryColor().primeryColor,
                      ),
                    ),
                    SizedBox(width: CustomSizes.customW(context) * .04),
                    CustomPlusMinusIcon(index: index),
                    SizedBox(width: CustomSizes.customW(context) * .04),

                    InkWell(
                      onTap: onTap,
                      child: Icon(iconData, color: iconColor, size: iconSize),
                    ),
                  ],
                ),
              ],
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                errorBuilder: (context, error, stackTrace) =>
                    Icon(Icons.image_not_supported_outlined),
                provider.myDatum!.data.items[index].image,
                height: CustomSizes.customH(context) * .08,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
