import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:get/get_core/get_core.dart';
import 'package:pharmacy_application/ui/Categories/Categories.dart';
import 'package:pharmacy_application/ui/Prescrption/image_picker.dart';
import 'package:pharmacy_application/ui/Prescrption/model_provider_prescrption/provider_post_prescrption.dart';
import 'package:pharmacy_application/ui/add_adress/add_address.dart';
import 'package:pharmacy_application/ui/add_adress/add_address_true.dart';
import 'package:pharmacy_application/ui/add_adress/add_address_two.dart';
import 'package:pharmacy_application/ui/add_adress/model_provider_add_address/provider_post_add_address.dart';
import 'package:pharmacy_application/ui/add_adress/model_provider_add_address/provider_put_asdefault.dart';
import 'package:pharmacy_application/ui/add_adress/model_provider_get/provider_get_address.dart';
import 'package:pharmacy_application/ui/add_adress/provider_delete/provider_delete_add_address.dart';
import 'package:pharmacy_application/ui/bottom_navigation_bar/custom_bottom_navigation_bar.dart';
import 'package:pharmacy_application/ui/bottom_navigation_bar/favourites/provider_favourite.dart';
import 'package:pharmacy_application/ui/bottom_navigation_bar/provider_log_out.dart';
import 'package:pharmacy_application/ui/cart/Confirm_order.dart';
import 'package:pharmacy_application/ui/cart/cart.dart';
import 'package:pharmacy_application/ui/cart/model_provider_confirm_order/provider_post_confirm_order.dart';
import 'package:pharmacy_application/ui/cart/model_provider_get_orders/provider_get_confirm_orders.dart';
import 'package:pharmacy_application/ui/cart/provider_add_cart.dart';
import 'package:pharmacy_application/ui/cart/provider_delete.dart';
import 'package:pharmacy_application/ui/cart/provider_put_add_cart.dart';
import 'package:pharmacy_application/ui/cart/provider_shopping_cart_complete.dart';
import 'package:pharmacy_application/ui/contact_us/contact_us.dart';
import 'package:pharmacy_application/ui/contact_us/model_provider/provider_post_contact_us.dart';
import 'package:pharmacy_application/ui/description_of_medicines/description_of_medicines.dart';
import 'package:pharmacy_application/ui/description_of_medicines/provider_show_products.dart';
import 'package:pharmacy_application/ui/drawer/Privacy_Policy/Privacy_Policy.dart';
import 'package:pharmacy_application/ui/drawer/Terms_and_Conditions/Terms_and_Conditions.dart';
import 'package:pharmacy_application/ui/drawer/about_us/about_us.dart';
import 'package:pharmacy_application/ui/drawer/favorites.dart';
import 'package:pharmacy_application/ui/drawer/model_provider_about_us/provider_get_about_us.dart';
import 'package:pharmacy_application/ui/drawer/model_provider_favourites/provider_post_favourite.dart';
import 'package:pharmacy_application/ui/home.dart';
import 'package:pharmacy_application/ui/language/language.dart';
import 'package:pharmacy_application/ui/language/translation/ar.dart';
import 'package:pharmacy_application/ui/language/translation/en.dart';
import 'package:pharmacy_application/ui/language/translation/translation.dart';
import 'package:pharmacy_application/ui/medicines/medicines.dart';
import 'package:pharmacy_application/ui/my_points/model_provider/provider_get_my_points.dart';
import 'package:pharmacy_application/ui/my_points/my_points.dart';
import 'package:pharmacy_application/ui/orders/orders.dart';
import 'package:pharmacy_application/ui/profile/profile_without_icon.dart';
import 'package:pharmacy_application/ui/profile/provider-profile_witout_icon.dart';
import 'package:pharmacy_application/ui/profile/provider_profile.dart';
import 'package:pharmacy_application/ui/regester/provider_register.dart';
import 'package:pharmacy_application/ui/regester/regester.dart';
import 'package:pharmacy_application/ui/sign_in/autho_wrapper.dart';
import 'package:pharmacy_application/ui/sign_in/provider_category.dart';
import 'package:pharmacy_application/ui/sign_in/provider_controller.dart';
import 'package:pharmacy_application/ui/sign_in/provider_get_products.dart';
import 'package:pharmacy_application/ui/sign_in/sign_in_screen.dart';
import 'package:provider/provider.dart';
import 'package:get/get.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ProviderController()),
        ChangeNotifierProvider(create: (context) => ProviderRegister()),
        ChangeNotifierProvider(create: (context) => ProviderProfile()),
        ChangeNotifierProvider(
          create: (context) => ProviderprofileWitoutIcon(),
        ),
        ChangeNotifierProvider(create: (context) => ProviderLogOut()),
        ChangeNotifierProvider(create: (context) => ProviderCategory()),
        ChangeNotifierProvider(create: (context) => ProviderGetProducts()),
        ChangeNotifierProvider(create: (context) => ProviderShowProducts()),
        ChangeNotifierProvider(
          create: (context) => ProviderShoppingCartComplete(),
        ),
        ChangeNotifierProvider(create: (context) => ProviderAddCart()),
        ChangeNotifierProvider(create: (context) => ProviderPutAddCart()),
        ChangeNotifierProvider(create: (context) => ProviderDelete()),
        ChangeNotifierProvider(create: (context) => ProviderFavourite()),
        ChangeNotifierProvider(create: (context) => ProviderPostFavourite()),
        ChangeNotifierProvider(create: (context) => ProviderPostPrescrption()),
        ChangeNotifierProvider(create: (context) => ProviderGetMyPoints()),
        ChangeNotifierProvider(create: (context) => ProviderPostAddAddress()),
        ChangeNotifierProvider(create: (context) => ProviderGetAddress()),
        ChangeNotifierProvider(create: (context) => ProviderPutAsdefault()),
        ChangeNotifierProvider(create: (context) => ProviderDeleteAddAddress()),
        ChangeNotifierProvider(create: (context) => ProviderPostConfirmOrder()),
        ChangeNotifierProvider(create: (context) => ProviderGetConfirmOrders()),
        ChangeNotifierProvider(create: (context) => ProviderGetAboutUs()),
        ChangeNotifierProvider(create: (context) => ProviderPostContactUs()),
      ],
      child: GetMaterialApp(
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          //DefaultCupertinoLocalizations.delegate,
        ],
        translations: Translation(getAr(), getEn()),
        locale: Locale("ar"),
        fallbackLocale: Locale("en"),
        home: AuthoWrapper(),
        routes: {
          '/categories': (context) => Categories(),
          '/medicines': (context) => Medicines(),
          '/buttomNavigationBar': (context) => CustomBottomNavigationBar(),
          '/Register': (context) => Regester(),
          '/login': (context) => SignInScreen(),
          '/Cart': (context) => Cart(),
          '/confirm': (context) => ConfirmOrder(),
          '/profile_without_icon': (context) => ProfileWithoutIcon(),
          '/medicines': (context) => Medicines(),
          '/favorites': (context) => Favorites(),
          '/contactUs': (context) => ContactUs(),
          '/add_address_two': (context) => AddAddressTwo(),
          '/language': (context) => Language(),
          '/add_address': (context) => AddAddress(),
          '/add_address_true': (context) => AddAddressTrue(),
          '/orders': (context) => Orders(),
          '/continue_shopping': (context) => Categories(),
          '/my_points': (context) => MyPoints(),
          '/image_picker': (context) => ImagePickerss(),
          "/AboutUs": (context) => AboutUs(),
          "/Terms_and_Conditions": (context) => TermsAndConditions(),
          "/PrivacyPolicy": (context) => PrivacyPolicy(),
        },
      ),
    );
  }
}
