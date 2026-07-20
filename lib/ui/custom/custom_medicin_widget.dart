import 'package:flutter/material.dart';
import 'package:pharmacy_application/ui/cart/provider_add_cart.dart';
import 'package:pharmacy_application/ui/cart/provider_shopping_cart_complete.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:pharmacy_application/ui/custom_list_of_medicines/custom_list_of_medicines.dart';
import 'package:pharmacy_application/ui/description_of_medicines/description_of_medicines.dart';
import 'package:pharmacy_application/ui/description_of_medicines/provider_show_products.dart';
import 'package:pharmacy_application/ui/drawer/favorite_icon.dart';
import 'package:pharmacy_application/ui/sign_in/model_of_products.dart';
import 'package:pharmacy_application/ui/sign_in/provider_get_products.dart';
import 'package:provider/provider.dart';

class CustomMedicinWidget extends StatelessWidget {
  final CustomListOfMedicines item;
  CustomMedicinWidget({
    super.key,
    required this.item,
    required this.favoriteIconCheck,
    this.productId,
  });
  final bool favoriteIconCheck;
  final int? productId;

  @override
  Widget build(BuildContext context) {
    // final productProvider = Provider.of<ProviderGetProducts>(context);
    return InkWell(
      onTap: () async {
        await Provider.of<ProviderShowProducts>(
          context,
          listen: false,
        ).getResponse(productId!);

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DescriptionOfMedicines()),
        );
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        elevation: 5,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    errorBuilder: (context, error, stackTrace) =>
                        Icon(Icons.image_not_supported_outlined),
                    item.image,
                    //  productProvider.myDatum!.data![index].image,
                    height: 170,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                //  if (favoriteIconCheck) FavoriteIcon(),
                Positioned(
                  bottom: 10,
                  right: 10,
                  child: Container(
                    child: Center(
                      child: InkWell(
                        onTap: () async {
                          final addProvider = Provider.of<ProviderAddCart>(
                            context,
                            listen: false,
                          );
                          final cartProvider =
                              Provider.of<ProviderShoppingCartComplete>(
                                context,
                                listen: false,
                              );
                          bool isExist = cartProvider.myDatum!.data.items.any(
                            (item) => item.productId == productId,
                          );
                          if (!isExist) {
                            await addProvider.postData(context, productId!);
                            await cartProvider.getResponse();
                          }
                          Navigator.pushNamed(context, '/Cart');
                        },
                        child: Icon(
                          Icons.add,
                          color: PrimaryColor().primeryColor,
                        ),
                      ),
                    ),
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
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
                    item.nameOfProduct,
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
                  ),
                  Text(
                    item.behinedName!,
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
                // productProvider.myDatum!.data![index].description,
                item.descriptionOfName,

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
                  Text(
                    item.newPrice,

                    // productProvider.myDatum!.data![index].offerPrice!,
                    style: TextStyle(
                      color: PrimaryColor().primeryColor,
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(width: 70),
                  Text(
                    item.oldPrice,

                    // productProvider.myDatum!.data![index].price,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: Colors.redAccent,
                      decoration: TextDecoration.lineThrough,
                      decorationColor: Colors.redAccent,
                      decorationThickness: 2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
