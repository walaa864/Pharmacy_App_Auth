import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/Categories/Categories.dart';
import 'package:pharmacy_application/ui/Prescrption/Prescrption.dart';
import 'package:pharmacy_application/ui/add_adress/model_provider_get/provider_get_address.dart';
import 'package:pharmacy_application/ui/bottom_navigation_bar/favourites/provider_favourite.dart';
import 'package:pharmacy_application/ui/bottom_navigation_bar/provider_log_out.dart';
import 'package:pharmacy_application/ui/cart/cart.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:pharmacy_application/ui/custom_text_form_field/custom_text_form_field.dart';
import 'package:pharmacy_application/ui/drawer/custom_list_tile.dart';
import 'package:pharmacy_application/ui/drawer/custom_list_tile_without_leading.dart';
import 'package:pharmacy_application/ui/drawer/model_provider_about_us/provider_get_about_us.dart';
import 'package:pharmacy_application/ui/home.dart';
import 'package:pharmacy_application/ui/my_points/model_provider/provider_get_my_points.dart';
import 'package:pharmacy_application/ui/my_points/my_points.dart';
import 'package:pharmacy_application/ui/profile/profile.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class CustomBottomNavigationBar extends StatefulWidget {
  CustomBottomNavigationBar({super.key});

  @override
  State<CustomBottomNavigationBar> createState() =>
      _CustomBottomNavigationBarState();
}

class _CustomBottomNavigationBarState extends State<CustomBottomNavigationBar> {
  // final List<Widget> screens = [
  //   Home(),
  //   Categories(),
  //   Prescrption(),
  //   Cart(index:index ,),
  //   Profile(),
  // ];
  List<BottomNavigationBarItem> myList = [
    BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
    BottomNavigationBarItem(
      icon: Icon(Icons.category_outlined),
      label: 'Categories',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.note_add_outlined),
      label: 'Prescrption',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.shopping_cart_outlined),
      label: 'Cart',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.person_2_outlined),
      label: 'Profile',
    ),
  ];
  int index = 0;
  int cartCount = 2;
  int currentIndex = 0;
  final List<Widget> screens = [
    Home(),
    Categories(),
    Prescrption(),
    Cart(),
    Profile(),
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProviderLogOut>(context);
    final favouriteProvider = Provider.of<ProviderFavourite>(context);
    final MyPointsProvider = Provider.of<ProviderGetMyPoints>(context);
    final getAboutUsProvider = Provider.of<ProviderGetAboutUs>(context);
    // if (favouriteProvider.loader) {
    //   return const Scaffold(body: Center(child: CircularProgressIndicator()));
    // }

    // if (favouriteProvider.error) {
    //   return const Scaffold(body: Center(child: Text("Something went wrong")));
    // }

    // if (favouriteProvider.myDatum == null) {
    //   return const Scaffold(body: Center(child: Text("No product data")));
    // }
    return Scaffold(
      drawer: index == 0
          ? Drawer(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      child: Padding(
                        padding: EdgeInsets.only(
                          top: CustomSizes.customH(context) * 0.04,
                          left: CustomSizes.customW(context) * .7,
                        ),
                        child: IconButton(
                          icon: Icon(Icons.close),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          color: Colors.white,
                        ),
                      ),
                      decoration: BoxDecoration(
                        color: PrimaryColor().primeryColor,
                      ),
                      height: CustomSizes.customH(context) * 0.1,
                      width: CustomSizes.customW(context),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: CustomSizes.customW(context) * 0.03,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: CustomSizes.customH(context) * .03),
                          Text(
                            provider.loader
                                ? 'loading'
                                : provider.myDatum?.data?.name ?? '',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff000000),
                            ),
                          ),
                          Text(
                            provider.loader
                                ? 'loading'
                                : provider.myDatum?.data?.email ?? '',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff817B7B),
                            ),
                          ),
                          Divider(color: Color(0xffD9D9D9), thickness: 2),
                          SizedBox(height: CustomSizes.customH(context) * .01),
                          Text(
                            'My Account'.tr,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff22B935),
                            ),
                          ),
                          SizedBox(height: CustomSizes.customH(context) * .01),
                          CustomListTile(
                            ontap: () {
                              Navigator.pushNamed(context, '/my_points');
                            },
                            leftIcon: Icons.monetization_on,
                            text: 'My Points'.tr,
                          ),
                          CustomListTile(
                            ontap: () async {
                              final provider = Provider.of<ProviderGetAddress>(
                                context,
                                listen: false,
                              );

                              await provider.getResponse();

                              if (provider.myDatum == null ||
                                  provider.myDatum!.data.isEmpty) {
                                Navigator.pushNamed(context, '/add_address');
                              } else {
                                Navigator.pushNamed(
                                  context,
                                  '/add_address_two',
                                );
                              }
                            },
                            leftIcon: Icons.location_on,
                            text: 'Add Address'.tr,
                          ),
                          InkWell(
                            onTap: () {
                              // await favouriteProvider.getResponse();
                              Navigator.pushNamed(context, '/favorites');
                            },
                            child: CustomListTile(
                              leftIcon: Icons.favorite,
                              text: 'Favorites'.tr,
                            ),
                          ),
                          CustomListTile(
                            ontap: () {
                              Navigator.pushNamed(context, '/orders');
                            },
                            leftIcon: Icons.list,
                            text: 'Orders'.tr,
                          ),
                          SizedBox(height: CustomSizes.customH(context) * .01),
                          Text(
                            'Settings'.tr,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff22B935),
                            ),
                          ),
                          SizedBox(height: CustomSizes.customH(context) * .01),
                          CustomListTile(
                            ontap: () {
                              Navigator.pushNamed(context, '/language');
                            },
                            leftIcon: Icons.language,
                            text: 'Language'.tr,
                          ),
                          CustomListTile(
                            ontap: () {
                              Navigator.pushNamed(context, '/contactUs');
                            },
                            leftIcon: Icons.phone,
                            text: 'Contact Us'.tr,
                          ),
                          SizedBox(height: CustomSizes.customH(context) * .01),
                          Text(
                            'Links'.tr,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff22B935),
                            ),
                          ),
                          SizedBox(height: CustomSizes.customH(context) * .01),
                          CustomListTileWithoutLeading(
                            onTap: () async {
                              await getAboutUsProvider.getResponse();
                              if (!getAboutUsProvider.error) {
                                Navigator.pushNamed(context, "/AboutUs");
                              }
                            },
                            text: 'About Us'.tr,
                          ),
                          CustomListTileWithoutLeading(
                            onTap: () async {
                              await getAboutUsProvider.getResponse();
                              if (!getAboutUsProvider.error) {
                                Navigator.pushNamed(
                                  context,
                                  "/Terms_and_Conditions",
                                );
                              }
                            },
                            text: 'Terms and Conditions'.tr,
                          ),
                          CustomListTileWithoutLeading(
                            onTap: () async {
                              await getAboutUsProvider.getResponse();
                              if (!getAboutUsProvider.error) {
                                Navigator.pushNamed(context, "/PrivacyPolicy");
                              }
                            },
                            text: 'Privacy Policy'.tr,
                          ),
                          SizedBox(height: CustomSizes.customH(context) * .01),
                          Card(
                            elevation: 2,
                            child: ListTile(
                              onTap: () {
                                provider.loader
                                    ? CircularProgressIndicator()
                                    : provider.postData(context);
                              },
                              leading: Container(
                                width: 25,
                                height: 25,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(25),
                                  color: Color(0xffC8230D1A),
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.logout,
                                    color: Color(0xffC8230D),
                                    size: 16,
                                  ),
                                ),
                              ),

                              trailing: Icon(
                                Icons.arrow_forward_ios,
                                color: Color(0xff888787B2),
                                size: 16,
                              ),
                              title: Text(
                                'Logout'.tr,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xffC8230D),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: CustomSizes.customH(context) * .02),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: CustomSizes.customW(context) * 0.1,
                            ),
                            child: Divider(
                              color: Color(0xffD9D9D9),
                              thickness: 1,
                            ),
                          ),
                          Center(
                            child: Text(
                              'Follow Us'.tr,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff22B935),
                              ),
                            ),
                          ),
                          SizedBox(height: CustomSizes.customH(context) * .01),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )
          : null,
      appBar: index == 0
          ? PreferredSize(
              preferredSize: Size(
                CustomSizes.customW(context),
                CustomSizes.customH(context) * .17,
              ),
              child: AppBar(
                actions: [
                  Stack(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.shopping_cart_outlined),
                      ),
                      Positioned(
                        top: 8,
                        right: 12,
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: PrimaryColor().primeryColor,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(width: 1, color: Colors.white),
                          ),
                          child: Center(
                            child: Text(
                              '$cartCount',
                              style: TextStyle(
                                fontSize: 6,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
                centerTitle: true,
                bottom: PreferredSize(
                  preferredSize: Size(CustomSizes.customW(context) * .02, 40),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 20,
                    ),
                    child: CustomTextFormField(
                      fillColor: PrimaryColor().secondaryColor,
                      keyboardType: TextInputType.text,
                      hintText: 'Search ...'.tr,
                      hintTextColor: Color(0xff898888),

                      prefixIcon: Padding(
                        padding: const EdgeInsets.only(left: 15.0),
                        child: Icon(
                          Icons.search,
                          color: PrimaryColor().primeryColor,
                        ),
                      ),
                      rad: 50,
                      isDenese: true,
                      borderSideColor: PrimaryColor().primeryColor,
                    ),
                  ),
                ),
                iconTheme: IconThemeData(color: PrimaryColor().secondaryColor),
                backgroundColor: PrimaryColor().primeryColor,
                title: Column(
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Abdel Aziz street'.tr,
                          style: TextStyle(
                            color: PrimaryColor().secondaryColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                        SizedBox(width: 10),
                        Icon(Icons.location_on_outlined),
                      ],
                    ),
                  ],
                ),
              ),
            )
          : null,
      body: screens[index],
      bottomNavigationBar: BottomNavigationBar(
        selectedFontSize: 12,
        unselectedFontSize: 10,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        items: myList,
        currentIndex: index,
        selectedItemColor: PrimaryColor().primeryColor,
        unselectedItemColor: Color(0xff0A1624),
        onTap: (value) {
          setState(() {
            index = value;
          });
        },
      ),
    );
  }
}
