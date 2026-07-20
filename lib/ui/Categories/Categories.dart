import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:pharmacy_application/ui/home.dart';
import 'package:pharmacy_application/ui/sign_in/provider_category.dart';
import 'package:provider/provider.dart';

class Categories extends StatelessWidget {
  //   final List<String> categoriesList = [
  //     'assets/b93eb7293153e1a82a4e0dc7d814955d2659648f.png',
  //     'assets/41b077996ff6945e7d345b99220ab999fdcb21b9.png',
  //     'assets/59b7e5af2db8bbe014c05d225e193e7f8472a6c4.png',
  //     'assets/b93eb7293153e1a82a4e0dc7d814955d2659648f.png',
  //     'assets/41b077996ff6945e7d345b99220ab999fdcb21b9.png',
  //     'assets/59b7e5af2db8bbe014c05d225e193e7f8472a6c4.png',
  //     'assets/b93eb7293153e1a82a4e0dc7d814955d2659648f.png',
  //     'assets/41b077996ff6945e7d345b99220ab999fdcb21b9.png',
  //     'assets/59b7e5af2db8bbe014c05d225e193e7f8472a6c4.png',
  //   ];
  //   final List<String> namesOfCategoriesList = [
  //     'Vitamins',
  //     'Cosmetics',
  //     'Medicines',
  //     'Vitamins',
  //     'Cosmetics',
  //     'Medicines',
  //     'Vitamins',
  //     'Cosmetics',
  //     'Medicines',
  //   ];
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProviderCategory>(context);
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
          'Categories'.tr,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: PrimaryColor().secondaryColor,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.only(
          top: CustomSizes.customH(context) * .07,
          right: CustomSizes.customW(context) * 0.04,
          left: CustomSizes.customW(context) * 0.04,
        ),
        child: GridView.builder(
          itemCount: provider.myDatum?.data?.length ?? 0,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            childAspectRatio: .7,
            crossAxisCount: 3,
            crossAxisSpacing: CustomSizes.customW(context) * 0.04,
            mainAxisSpacing: CustomSizes.customH(context) * .03,
          ),
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/medicines');
              },
              child: Column(
                children: [
                  Container(
                    width: CustomSizes.customW(context) * 0.5,
                    height: CustomSizes.customH(context) * .15,
                    child: Center(
                      child: Image.network(
                        provider.myDatum?.data?[index].image ?? '',
                        errorBuilder: (context, error, _) =>
                            Icon(Icons.image_not_supported_rounded),
                        height: CustomSizes.customH(context) * .1,
                      ),
                    ),
                    decoration: BoxDecoration(
                      color: Color(0xff22B9351A),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      top: CustomSizes.customH(context) * .001,
                    ),

                    child: Text(
                      provider.myDatum?.data?[index].name ?? '',

                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
