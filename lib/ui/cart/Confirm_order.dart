import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/add_adress/model_provider_get/provider_get_address.dart';
import 'package:pharmacy_application/ui/cart/model_provider_confirm_order/provider_post_confirm_order.dart';
import 'package:pharmacy_application/ui/cart/model_provider_get_orders/provider_get_confirm_orders.dart';
import 'package:pharmacy_application/ui/cart/provider_shopping_cart_complete.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:provider/provider.dart';

class ConfirmOrder extends StatelessWidget {
  const ConfirmOrder({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProviderShoppingCartComplete>(context);
    final getAddressProvider = Provider.of<ProviderGetAddress>(context);
    final postConfirmOrderProvider = Provider.of<ProviderPostConfirmOrder>(
      context,
    );
    print("cart = ${provider.myDatum}");
    print("address = ${getAddressProvider.myDatum}");
    print("post = ${postConfirmOrderProvider.myDatum}");
    if (provider.loader) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (provider.error) {
      return const Scaffold(body: Center(child: Text("Something went wrong")));
    }

    if (provider.myDatum == null) {
      return const Scaffold(body: Center(child: Text("No product data")));
    }
    final defaultAddress = getAddressProvider.myDatum!.data.firstWhere(
      (element) => element.isDefault,
      orElse: () => getAddressProvider.myDatum!.data[0],
    );
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            size: 15,
            Icons.arrow_back_ios_new_rounded,
            color: PrimaryColor().secondaryColor,
          ),
        ),
        backgroundColor: PrimaryColor().primeryColor,
        title: Text(
          'shopping cart'.tr,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: PrimaryColor().secondaryColor,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: CustomSizes.customW(context) * 0.05,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: CustomSizes.customH(context) * 0.04),
              Container(
                height: CustomSizes.customH(context) * 0.1,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: CustomSizes.customW(context) * 0.02,
                    vertical: CustomSizes.customH(context) * 0.02,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        color: Color(0xffC8230D),
                        size: 35,
                      ),
                      SizedBox(width: CustomSizes.customW(context) * 0.04),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Delivery place'.tr.tr,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff000000),
                            ),
                          ),
                          Text(
                            '${defaultAddress.streetName}, ${defaultAddress.area}',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w300,
                              color: Color(0xff888787),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Color(0xffF6F6F8),
                ),
              ),
              SizedBox(height: CustomSizes.customH(context) * 0.02),
              Text(
                'Shopping cart details'.tr,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff22B935),
                ),
              ),
              SizedBox(height: CustomSizes.customH(context) * 0.02),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: provider.myDatum!.data.items.length,
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Color(0xffF6F6F8),
                    ),
                    height: CustomSizes.customH(context) * 0.26,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: CustomSizes.customW(context) * 0.02,
                        vertical: CustomSizes.customH(context) * 0.02,
                      ),
                      child: Column(
                        children: [
                          Row(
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
                                ],
                              ),
                              Text(
                                "${provider.myDatum!.data.items[index].unitPrice} EL",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xff22B935),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

              SizedBox(height: CustomSizes.customH(context) * 0.09),
              Text(
                'Price'.tr,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff22B935),
                ),
              ),
              SizedBox(height: CustomSizes.customH(context) * 0.04),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Color(0xffF6F6F8),
                ),
                height: CustomSizes.customH(context) * 0.16,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: CustomSizes.customW(context) * 0.02,
                    vertical: CustomSizes.customH(context) * 0.02,
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Products'.tr,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff0A1624),
                            ),
                          ),
                          Text(
                            "${provider.myDatum!.data.summary.subtotal} EL",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff22B935),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: CustomSizes.customH(context) * 0.01),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Delivery'.tr,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff0A1624),
                            ),
                          ),
                          Text(
                            '${provider.myDatum!.data.summary.delivery} EL ',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff22B935),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: CustomSizes.customH(context) * 0.01),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total'.tr,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff0A1624),
                            ),
                          ),
                          Text(
                            '${provider.myDatum!.data.summary.total} EL ',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xffC8230D),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              Center(
                child: TextButton(
                  style: ButtonStyle(
                    minimumSize: WidgetStateProperty.all<Size?>(
                      Size(
                        CustomSizes.customW(context) * 0.4,
                        CustomSizes.customH(context) * .01,
                      ),
                    ),
                    backgroundColor: WidgetStateProperty.all<Color?>(
                      Color(0xff22B935),
                    ),
                    shape: WidgetStateProperty.all<RoundedRectangleBorder?>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  onPressed: () async {
                    await postConfirmOrderProvider.postData(defaultAddress.id);

                    if (!postConfirmOrderProvider.hasError) {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            contentPadding: EdgeInsets.zero,
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SizedBox(
                                  height: CustomSizes.customH(context) * .03,
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.green,
                                      width: 2,
                                    ),
                                    color: Colors.lightGreen,
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                  height: CustomSizes.customH(context) * .09,
                                  width: CustomSizes.customW(context) * .19,
                                  child: const Icon(
                                    Icons.check,
                                    color: Colors.green,
                                    size: 50,
                                  ),
                                ),
                                SizedBox(
                                  height: CustomSizes.customH(context) * .03,
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal:
                                        CustomSizes.customW(context) * .09,
                                  ),
                                  child: Text(
                                    postConfirmOrderProvider.myDatum!.message,
                                    style: const TextStyle(
                                      color: Color(0xff22B935),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),

                                SizedBox(
                                  height: CustomSizes.customH(context) * .03,
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    }
                  },

                  child: const Text(
                    "Complete",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
