import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:pharmacy_application/ui/custom/custom_medicin_widget.dart';
import 'package:pharmacy_application/ui/custom_list_of_medicines/custom_list_of_medicines.dart';
import 'package:pharmacy_application/ui/sign_in/provider_get_products.dart';
import 'package:provider/provider.dart';

class Medicines extends StatelessWidget {
  int index = 0;
  final List<String> medicinesList = [
    'assets/41fd9add5a138c1b5d8fcae9066b2116920a3d08.png',
    'assets/758d7956a1c8f59a67e921882b71ad3429ba4a2b.png',
    'assets/c954ba6d027b5c56b11a4b13f6e710a847f76bda.png',
    'assets/ef7165f536dd0569dde6a5b2abdb51bf2eda9a4e.png',
    'assets/bce1dfd3c742de403f8190661563739f6b7bb833.png',
    'assets/6276287353d6dc07a098f5c50a7c9a8d83056d6a.png',
  ];
  List<CustomListOfMedicines> descritionOfText = [
    CustomListOfMedicines(
      image: 'assets/41fd9add5a138c1b5d8fcae9066b2116920a3d08.png',

      nameOfProduct: 'Congestal 150 ml',
      behinedName: ' syrup',
      descriptionOfName:
          'A fever-reducing medicine that helps get rid of high fever A fever-reducing medic... ',
      newPrice: '50 El',
      oldPrice: '100 El',
    ),
    CustomListOfMedicines(
      nameOfProduct: 'Congestal 150 ml',
      behinedName: ' syrup',
      descriptionOfName:
          'A fever-reducing medicine that helps get rid of high fever A fever-reducing medic... ',
      newPrice: '50 El',
      oldPrice: '100 El',
      image: 'assets/758d7956a1c8f59a67e921882b71ad3429ba4a2b.png',
    ),
    CustomListOfMedicines(
      image: 'assets/c954ba6d027b5c56b11a4b13f6e710a847f76bda.png',
      nameOfProduct: 'Congestal 150 ml',
      behinedName: ' syrup',
      descriptionOfName:
          'A fever-reducing medicine that helps get rid of high fever A fever-reducing medic... ',
      newPrice: '50 El',
      oldPrice: '100 El',
    ),
    CustomListOfMedicines(
      image: 'assets/ef7165f536dd0569dde6a5b2abdb51bf2eda9a4e.png',

      nameOfProduct: 'Congestal 150 ml',
      behinedName: ' syrup',
      descriptionOfName:
          'A fever-reducing medicine that helps get rid of high fever A fever-reducing medic... ',
      newPrice: '50 El',
      oldPrice: '100 El',
    ),
    CustomListOfMedicines(
      image: 'assets/bce1dfd3c742de403f8190661563739f6b7bb833.png',

      nameOfProduct: 'Congestal 150 ml',
      behinedName: ' syrup',
      descriptionOfName:
          'A fever-reducing medicine that helps get rid of high fever A fever-reducing medic... ',
      newPrice: '50 El',
      oldPrice: '100 El',
    ),
    CustomListOfMedicines(
      nameOfProduct: 'Congestal 150 ml',
      behinedName: ' syrup',
      descriptionOfName:
          'A fever-reducing medicine that helps get rid of high fever A fever-reducing medic... ',
      newPrice: '50 El',
      oldPrice: '100 El',
      image: 'assets/6276287353d6dc07a098f5c50a7c9a8d83056d6a.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProviderGetProducts>(context);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: PrimaryColor().secondaryColor,
          ),
        ),
        backgroundColor: PrimaryColor().primeryColor,
        title: Text(
          'Medicines'.tr,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: PrimaryColor().secondaryColor,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: CustomSizes.customW(context) * .05,
          vertical: CustomSizes.customH(context) * .02,
        ),
        child: GridView.builder(
          itemCount: productProvider.myDatum?.data?.length ?? 0,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: CustomSizes.customH(context) * .004,
            crossAxisSpacing: CustomSizes.customH(context) * .004,
            childAspectRatio: .64,
          ),
          itemBuilder: (context, index) {
            final product = productProvider.myDatum?.data[index];

            if (product == null) {
              return const SizedBox(); // حماية من null
            }

            return CustomMedicinWidget(
              productId: product.id,
              item: CustomListOfMedicines(
                nameOfProduct: product.name ?? '',
                behinedName: product.category?.name ?? '',
                descriptionOfName: product.description ?? '',
                newPrice: product.offerPrice ?? product.price ?? '',
                oldPrice: product.price ?? '',
                image: product.image ?? '',
              ),

              favoriteIconCheck: false,
            );
          },
        ),
      ),
    );
  }
}
