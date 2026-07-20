import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/bottom_navigation_bar/custom_bottom_navigation_bar.dart';
import 'package:pharmacy_application/ui/carousel_slider/custom_carousel_slider.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:pharmacy_application/ui/custom/custom_medicin_widget.dart';
import 'package:pharmacy_application/ui/custom_list_of_medicines/custom_list_of_medicines.dart';
import 'package:pharmacy_application/ui/custom_text_button/custom_text_button.dart';
import 'package:pharmacy_application/ui/custom_text_form_field/custom_text_form_field.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:pharmacy_application/ui/drawer/custom_list_tile.dart';
import 'package:pharmacy_application/ui/drawer/custom_list_tile_without_leading.dart';
import 'package:pharmacy_application/ui/sign_in/provider_category.dart';
import 'package:pharmacy_application/ui/sign_in/provider_get_products.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class Home extends StatelessWidget {
  Home({super.key});
  final int activeIndex = 0;
  int cartCount = 2;
  List<CustomListOfMedicines> descritionOfText = [
    CustomListOfMedicines(
      nameOfProduct: 'Congestal 150 ml',
      behinedName: ' syrup',
      descriptionOfName:
          'A fever-reducing medicine that helps get rid of high fever A fever-reducing medic... ',
      newPrice: '50 El',
      oldPrice: '100 El',
      image: 'assets/41fd9add5a138c1b5d8fcae9066b2116920a3d08.png',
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
  ];

  final List<String> gridViewList = [
    'assets/b93eb7293153e1a82a4e0dc7d814955d2659648f.png',
    'assets/59b7e5af2db8bbe014c05d225e193e7f8472a6c4.png',
    'assets/41b077996ff6945e7d345b99220ab999fdcb21b9.png',
  ];
  final List<String> namesOfGridListView = [
    'Vitamins',
    'Cosmetics',
    'Medicines',
  ];

  static final Uri _url = Uri.parse('https://wa.me/201032676344');
  Future<void> _launchUrl() async {
    if (!await launchUrl(_url)) {
      throw Exception('Could not launch $_url');
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProviderCategory>(context);
    final productProvider = Provider.of<ProviderGetProducts>(context);
    final categories = provider.myDatum?.data ?? [];
    final products = productProvider.myDatum?.data ?? [];
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomCarouselSlider(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Row(
                children: [
                  Text(
                    'Categories'.tr,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
                  ),
                  Spacer(),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pushNamed('/categories');
                    },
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
                    onTap: () {
                      Navigator.of(context).pushNamed('/categories');
                    },
                    child: Icon(
                      Icons.arrow_forward_ios,
                      size: 15,
                      color: PrimaryColor().primeryColor,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 20, left: 20),
              child: InkWell(
                onTap: () {
                  Navigator.pushNamed(context, '/medicines');
                },
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: categories.length > 3 ? 3 : categories.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: CustomSizes.customW(context) * .05,
                  ),
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Color(0xff22B9351A),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              width: CustomSizes.customW(context) * 0.27,
                              height: CustomSizes.customH(context) * 0.09,
                            ),
                            SizedBox(
                              width: CustomSizes.customW(context) * 27,
                              height: CustomSizes.customH(context) * 0.09,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  fit: BoxFit.fill,
                                  categories[index].image ?? '',
                                ),
                              ),
                            ),
                          ],
                        ),
                        Text(
                          categories[index].name ?? '',
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Row(
                children: [
                  Text(
                    'Products'.tr,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
                  ),
                  Spacer(),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pushNamed('/medicines');
                    },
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
                    onTap: () {
                      Navigator.of(context).pushNamed('/medicines');
                    },
                    child: Icon(
                      size: 15,
                      Icons.arrow_forward_ios,
                      color: PrimaryColor().primeryColor,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 20, left: 20),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: (productProvider.myDatum?.data?.length ?? 0) > 4
                    ? 4
                    : (productProvider.myDatum?.data?.length ?? 0),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: .6,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 2,
                ),
                itemBuilder: (context, index) {
                  final product = productProvider.myDatum?.data?[index];

                  if (product == null) {
                    return const SizedBox();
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
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(100),
          child: Image.asset(
            width: double.infinity,
            'assets/9914549e-8403-4fbb-9b00-938454800f08.jpg',
            fit: BoxFit.fill,
          ),
        ),
        onPressed: () {
          _launchUrl();
        },
      ),
    );
  }
}
