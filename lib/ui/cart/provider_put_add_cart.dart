// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:pharmacy_application/model/dio_packege.dart';
// import 'package:pharmacy_application/ui/cart/model_add_cart.dart';
// import 'package:pharmacy_application/ui/cart/model_put_add_cart.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class ProviderPutAddCart with ChangeNotifier {
//   bool loader = false;
//   bool hasError = false;
//   ShoppingCartResponse? myDatum;
//   Future<void> patchData(BuildContext context) async {
//     try {
//       loader = true;
//       notifyListeners();
//       final SharedPreferences prefs = await SharedPreferences.getInstance();
//       final token = prefs.getString("token");
//       Response response = await dio().patch(
//         'cart/items/1',
//         data: {"quantity": 10},
//       );
//       if (response.statusCode == 200) {
//         myDatum = ShoppingCartResponse.fromJson(response.data);
//         notifyListeners();
//       } else if (response.statusCode == 422) {
//         hasError = true;
//         notifyListeners();
//       }
//     } catch (e) {
//       hasError = true;
//       notifyListeners();
//     } finally {
//       loader = false;
//       notifyListeners();
//     }
//   }
// }
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pharmacy_application/model/dio_packege.dart';
import 'package:pharmacy_application/ui/cart/model_put_add_cart.dart';

class ProviderPutAddCart with ChangeNotifier {
  bool loader = false;
  bool hasError = false;

  ShoppingCartResponse? myDatum;

  Future<void> patchData(
    BuildContext context,
    int productId,
    int quantity,
  ) async {
    try {
      loader = true;
      notifyListeners();

      Response response = await dio().patch(
        'cart/items/$productId',
        queryParameters: {"device_token": "cascnasjcnksancxnacjknfcrwhjfcrhfw"},
        data: {"quantity": quantity},
      );

      if (response.statusCode == 200) {
        print("PATCH DONE");
      } else {
        hasError = true;
      }
    } catch (e) {
      hasError = true;
      print(e);
    } finally {
      loader = false;
      notifyListeners();
    }
  }
}
