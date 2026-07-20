import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/bottom_navigation_bar/favourites/provider_favourite.dart';
import 'package:pharmacy_application/ui/cart/provider_add_cart.dart';
import 'package:pharmacy_application/ui/cart/provider_put_add_cart.dart';
import 'package:pharmacy_application/ui/cart/provider_shopping_cart_complete.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:pharmacy_application/ui/custom_list_of_medicines/custom_list_of_medicines.dart';
import 'package:pharmacy_application/ui/custom_plus_minus_buttons/custom_plus_minus_buttons.dart';
import 'package:pharmacy_application/ui/description_of_medicines/provider_show_products.dart';
import 'package:pharmacy_application/ui/drawer/favorite_icon.dart';
import 'package:pharmacy_application/ui/drawer/model_provider_favourites/provider_post_favourite.dart';
import 'package:provider/provider.dart';

class DescriptionOfMedicines extends StatelessWidget {
  List<CustomListOfMedicines> descriptionOfCard = [
    CustomListOfMedicines(
      nameOfProduct: 'Congestal 150 ml',
      descriptionOfName:
          'A fever-reducing medicine that helps get rid of high fever A fever-reducing medic... ',
      newPrice: '50 EL',
      oldPrice: '100 EL',
      behinedName: 'syrup',
      image: 'assets/fc067c95e5d6c20a21543eba96d2a7fc4849ded9.jpg',
    ),
    CustomListOfMedicines(
      nameOfProduct: 'Pills Bottle 100 g',
      descriptionOfName:
          'A fever-reducing medicine that helps get rid of high fever A fever-reducing medic... ',
      newPrice: '30 EL',
      oldPrice: '40 EL',
      image: 'assets/fc067c95e5d6c20a21543eba96d2a7fc4849ded9.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProviderShowProducts>(context);
    final ProviderAdd = Provider.of<ProviderAddCart>(context);
    final favouriteProvider = Provider.of<ProviderPostFavourite>(context);
    if (provider.loader) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (provider.error) {
      return const Scaffold(body: Center(child: Text("Something went wrong")));
    }

    if (provider.myDatum == null) {
      return const Scaffold(body: Center(child: Text("No product data")));
    }
    final cartProvider = Provider.of<ProviderShoppingCartComplete>(context);

    final putProvider = Provider.of<ProviderPutAddCart>(context, listen: false);

    if (cartProvider.myDatum == null) {
      return const SizedBox();
    }
    print("DETAILS PRODUCT ID = ${provider.myDatum!.data.id}");
    print("DETAILS PRODUCT NAME = ${provider.myDatum!.data.name}");

    for (var item in cartProvider.myDatum!.data.items) {
      print("CART PRODUCT ID = ${item.productId}");
      print("CART PRODUCT NAME = ${item.name}");
      print("CART QUANTITY = ${item.quantity}");
    }
    int quantity = 0;

    for (var item in cartProvider.myDatum!.data.items) {
      if (item.productId == provider.myDatum!.data.id) {
        quantity = item.quantity;
        break;
      }
    }
    return Scaffold(
      appBar: AppBar(
        backgroundColor: PrimaryColor().primeryColor,
        leading: IconButton(
          color: Colors.white,
          iconSize: 15,
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new),
        ),

        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Abdel Aziz street'.tr,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w300,
                color: PrimaryColor().secondaryColor,
              ),
            ),
            IconButton(
              iconSize: 20,
              onPressed: () {},
              icon: Icon(Icons.location_on_outlined),
              color: Colors.white,
            ),
          ],
        ),
        actions: [
          IconButton(
            color: Colors.white,
            onPressed: () {},
            icon: Icon(Icons.shopping_cart_outlined),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                provider.loader
                    ? CircularProgressIndicator()
                    : provider.error
                    ? Text("something error")
                    : Image.network(
                        errorBuilder: (context, error, stackTrace) =>
                            Icon(Icons.image_not_supported_outlined),
                        fit: BoxFit.fill,
                        width: CustomSizes.customW(context),
                        provider.myDatum!.data.image,
                        height: CustomSizes.customH(context) * .25,
                      ),
                provider.myDatum == null
                    ? const SizedBox()
                    : FavoriteIcon(
                        productId: provider.myDatum!.data.id,
                        isFavourite:
                            favouriteProvider.myDatum?.data.isFavourite ??
                            false,
                      ),
              ],
            ),
            SizedBox(height: CustomSizes.customH(context) * .02),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: CustomSizes.customW(context) * 0.03,
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Color(0xffF6F6F8),
                ),
                height: CustomSizes.customH(context) * .13,

                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: CustomSizes.customW(context) * .03,
                    vertical: CustomSizes.customH(context) * 0.03,
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            provider.myDatum!.data.name,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff000000),
                            ),
                          ),
                          Text(
                            provider.myDatum!.data.category.name,
                            style: TextStyle(
                              fontSize: 8,
                              fontWeight: FontWeight.w400,
                              color: Colors.black87,
                            ),
                          ),
                          Text(
                            'PHARMACY',
                            style: TextStyle(
                              fontSize: 8,
                              fontWeight: FontWeight.w400,
                              color: Color(0xffF49215),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        provider.myDatum!.data.description,
                        style: TextStyle(
                          fontSize: 7,
                          fontWeight: FontWeight.w400,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: CustomSizes.customH(context) * .02),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: CustomSizes.customW(context) * 0.03,
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Color(0xffF6F6F8),
                ),
                height: CustomSizes.customH(context) * .1,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: CustomSizes.customW(context) * .03,
                    vertical: CustomSizes.customH(context) * 0.01,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Price'.tr,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff0A1624),
                            ),
                          ),
                          Container(
                            width: CustomSizes.customW(context) * .15,
                            height: CustomSizes.customH(context) * .04,
                            decoration: BoxDecoration(
                              color: Color(0xff0A1624),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Center(
                              child: provider.myDatum!.data.offerPrice == null
                                  ? Text(
                                      provider.myDatum!.data.price,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xffFFFFFF),
                                      ),
                                    )
                                  : Text(
                                      provider.myDatum!.data.offerPrice!,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xffFFFFFF),
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        '100 Ml syrup',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: CustomSizes.customH(context) * .02),

            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: CustomSizes.customW(context) * 0.03,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomPlusMinusButtons(productId: provider.myDatum!.data.id),
                  TextButton.icon(
                    style: ButtonStyle(
                      shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      foregroundColor: WidgetStateProperty.all<Color>(
                        Colors.white,
                      ),
                      iconColor: WidgetStateProperty.all<Color>(Colors.white),
                      backgroundColor: WidgetStateProperty.all<Color>(
                        PrimaryColor().primeryColor,
                      ),
                    ),
                    onPressed: () async {
                      await cartProvider.getResponse();

                      final exists = cartProvider.myDatum!.data.items.any(
                        (item) => item.productId == provider.myDatum!.data.id,
                      );

                      print("PRODUCT EXISTS = $exists");

                      if (!exists) {
                        await ProviderAdd.postData(
                          context,
                          provider.myDatum!.data.id,
                        );

                        await cartProvider.getResponse();
                      }

                      Navigator.of(context).pushNamed('/Cart');
                    },
                    label: Text('Add To Card'.tr),
                    icon: Icon(Icons.shopping_cart_outlined),
                  ),
                ],
              ),
            ),
            SizedBox(height: CustomSizes.customH(context) * .02),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: CustomSizes.customW(context) * 0.03,
              ),
              child: Row(
                children: [
                  Text(
                    'Similar products'.tr,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff0A1624),
                    ),
                  ),
                  SizedBox(width: CustomSizes.customW(context) * .33),
                  InkWell(
                    onTap: () {},
                    child: Text(
                      'View All'.tr,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: PrimaryColor().primeryColor,
                      ),
                    ),
                  ),
                  SizedBox(width: 10),

                  InkWell(
                    onTap: () {},
                    child: Icon(
                      Icons.arrow_forward_ios,
                      size: 15,
                      color: PrimaryColor().primeryColor,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: CustomSizes.customH(context) * .02),

            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: CustomSizes.customW(context) * 0.03,
              ),
              child: GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: provider.myDatum!.data.similar.length,

                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: CustomSizes.customH(context) * .004,
                  childAspectRatio: .57,
                ),
                itemBuilder: (context, index) {
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 4,
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: provider.loader
                                  ? CircularProgressIndicator()
                                  : provider.error
                                  ? Text("something error")
                                  : Image.network(
                                      errorBuilder:
                                          (context, error, stackTrace) => Icon(
                                            Icons.image_not_supported_outlined,
                                          ),
                                      height:
                                          CustomSizes.customH(context) * .28,
                                      width: CustomSizes.customW(context) * .5,
                                      fit: BoxFit.fill,
                                      provider
                                          .myDatum!
                                          .data
                                          .similar[index]
                                          .image,
                                    ),
                            ),
                            Positioned(
                              bottom: CustomSizes.customH(context) * .01,
                              right: CustomSizes.customW(context) * .01,
                              child: Container(
                                width: CustomSizes.customW(context) * 0.11,
                                height: CustomSizes.customH(context) * .05,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(34),
                                ),
                                child: InkWell(
                                  onTap: () {},
                                  child: Icon(
                                    Icons.add,
                                    size: 25,
                                    color: PrimaryColor().primeryColor,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 4),
                          child: Row(
                            children: [
                              Text(
                                provider.myDatum!.data.similar[index].name,
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),

                              // if (descriptionOfCard[index].behinedName != null)
                              Text(
                                provider
                                    .myDatum!
                                    .data
                                    .similar[index]
                                    .category
                                    .name,
                                style: TextStyle(
                                  color: Color(0xff3C3B3B),
                                  fontSize: 6,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 1, left: 4),
                          child: Text(
                            provider.myDatum!.data.similar[index].description,
                            style: TextStyle(
                              color: Color(0xff999999),
                              fontSize: 7,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 4),
                          child: Row(
                            children: [
                              (provider
                                          .myDatum!
                                          .data
                                          .similar[index]
                                          .offerPrice !=
                                      null)
                                  ? Row(
                                      children: [
                                        Text(
                                          provider
                                              .myDatum!
                                              .data
                                              .similar[index]
                                              .offerPrice!,
                                          style: TextStyle(
                                            color: PrimaryColor().primeryColor,
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        //: SizedBox()
                                        SizedBox(
                                          width:
                                              CustomSizes.customW(context) * .2,
                                        ),

                                        Text(
                                          provider
                                              .myDatum!
                                              .data
                                              .similar[index]
                                              .price,
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.redAccent,
                                            decoration:
                                                TextDecoration.lineThrough,
                                            decorationColor: Colors.redAccent,
                                            decorationThickness: 2,
                                          ),
                                        ),
                                      ],
                                    )
                                  : Text(
                                      provider
                                          .myDatum!
                                          .data
                                          .similar[index]
                                          .price,
                                      style: TextStyle(
                                        color: PrimaryColor().primeryColor,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
