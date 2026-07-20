import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/add_adress/model_provider_get/provider_get_address.dart';
import 'package:pharmacy_application/ui/cart/custom_image_text_buttons.dart';
import 'package:pharmacy_application/ui/cart/provider_delete.dart';
import 'package:pharmacy_application/ui/cart/provider_shopping_cart_complete.dart';
import 'package:pharmacy_application/ui/cart/provider_shopping_cart_empty.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:provider/provider.dart';

class Cart extends StatelessWidget {
  int countInCart = 0;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProviderShoppingCartComplete>(context);
    final deleteProvider = Provider.of<ProviderDelete>(context);
    final getAddressProvider = Provider.of<ProviderGetAddress>(context);
    if (provider.loader) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (provider.error) {
      return const Scaffold(body: Center(child: Text("Something went wrong")));
    }

    if (provider.myDatum == null) {
      return const Scaffold(body: Center(child: Text("No product data")));
    }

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
            horizontal: CustomSizes.customW(context) * .06,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: CustomSizes.customH(context) * .02),
              Text(
                'Pain relief medications'.tr,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
              SizedBox(height: CustomSizes.customH(context) * .02),

              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: provider.myDatum!.data.items.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 1,
                  mainAxisSpacing: CustomSizes.customH(context) * .05,
                ),
                itemBuilder: (context, index) {
                  final item = provider.myDatum!.data.items[index];
                  return CustomImageTextButtons(
                    index: index,
                    iconData: Icons.delete,
                    iconColor: Colors.red,
                    iconSize: 15,
                    onTap: () async {
                      // print("DELETE ID = ${item.productId}");

                      await deleteProvider.deleteData(item.productId);

                      // print("DELETE PROVIDER DATA");
                      // print(deleteProvider.myDatum?.data.items.length);

                      await provider.getResponse();
                      // print("CART SCREEN AFTER DELETE");
                      // print(provider.myDatum!.data.items.length);

                      // for (var item in provider.myDatum!.data.items) {
                      //   print("SCREEN ITEM ID = ${item.productId}");
                      // }

                      // print("CART PROVIDER DATA");
                      // print(provider.myDatum?.data.items.length);
                    },
                  );
                },
              ),

              SizedBox(height: CustomSizes.customH(context) * .02),
              //CustomImageTextButtons(),
              SizedBox(height: CustomSizes.customH(context) * .03),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${'Available points'.tr}: ${provider.myDatum!.data.points.total}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff70BB7A),
                    ),
                  ),
                  Text(
                    '${provider.myDatum!.data.points.price} EL',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff545454),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.only(
                  left: CustomSizes.customW(context) * .06,
                ),
                child: Text(
                  provider.myDatum!.data.points.expire ?? '',

                  style: TextStyle(
                    fontSize: 8,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff888787),
                  ),
                ),
              ),
              SizedBox(height: CustomSizes.customH(context) * .014),
              Divider(color: Color(0xffD9D8D9F5), thickness: 1),
              SizedBox(height: CustomSizes.customH(context) * .02),
              Center(
                child: Text(
                  'Do you want apply this point now?'.tr,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff757373),
                  ),
                ),
              ),
              SizedBox(height: CustomSizes.customH(context) * .01),
              Center(
                child: TextButton(
                  style: ButtonStyle(
                    padding: WidgetStateProperty.all<EdgeInsetsGeometry>(
                      EdgeInsets.zero,
                    ),
                    shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    backgroundColor: WidgetStateProperty.all<Color?>(
                      Color(0xffFFDD55),
                    ),
                    minimumSize: WidgetStateProperty.all<Size?>(
                      Size(
                        CustomSizes.customW(context) * .3,

                        CustomSizes.customH(context) * .05,
                      ),
                    ),
                  ),
                  onPressed: () {},
                  child: Text(
                    'Apply point'.tr,
                    style: TextStyle(
                      fontSize: 12,
                      backgroundColor: Color(0xffFFDD55),
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(height: CustomSizes.customH(context) * .02),
              Container(
                height: CustomSizes.customH(context) * .1,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: Color(0xff22B9351A),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: CustomSizes.customW(context) * .03,
                    vertical: CustomSizes.customH(context) * .02,
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Subtotal ${provider.myDatum!.data.items.length} products ',
                            style: TextStyle(
                              fontSize: 11,

                              fontWeight: FontWeight.w400,
                              color: Color(0xff0A1624),
                            ),
                          ),
                          Text(
                            "${provider.myDatum!.data.summary.subtotal} EL",
                            style: TextStyle(
                              fontSize: 12,

                              fontWeight: FontWeight.w500,
                              color: Color(0xffC8230D),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Delivery'.tr,
                            style: TextStyle(
                              fontSize: 10,

                              fontWeight: FontWeight.w400,
                              color: Color(0xff0A1624),
                            ),
                          ),
                          Text(
                            '${provider.myDatum!.data.summary.delivery} EL ',
                            style: TextStyle(
                              fontSize: 12,

                              fontWeight: FontWeight.w500,
                              color: Color(0xff22B935),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: CustomSizes.customH(context) * .02),
              Row(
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
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      side: WidgetStateProperty.all<BorderSide>(
                        BorderSide(color: Color(0xff22B935)),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushNamed(context, '/continue_shopping');
                    },
                    child: Text(
                      'Continue Shopping'.tr,
                      style: TextStyle(
                        fontSize: 12,

                        fontWeight: FontWeight.w500,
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
                      await getAddressProvider.getResponse();

                      Navigator.of(context).pushNamed('/confirm');
                    },
                    child: Text(
                      'Buy',
                      style: TextStyle(
                        fontSize: 12,

                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
