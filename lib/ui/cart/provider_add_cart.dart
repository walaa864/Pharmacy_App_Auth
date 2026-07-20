// import 'package:dio/dio.dart';
// import 'package:flutter/widgets.dart';
// import 'package:pharmacy_application/model/dio_packege.dart';
// import 'package:pharmacy_application/ui/cart/model_add_cart.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class ProviderAddCart with ChangeNotifier {
//   bool loader = false;
//   bool hasError = false;
//   CartResponse? myDatum;
//   Future<void> postData(BuildContext context) async {
//     try {
//       loader = true;
//       notifyListeners();
//       final SharedPreferences prefs = await SharedPreferences.getInstance();
//       final token = prefs.getString("token");
//       Response response = await dio().post(
//         'cart/items',
//         data: {
//           "product_id": 3,
//           "quantity": 1,
//           "unit_type": "box",
//           "device_token": "cascnasjcnksancxnacjknfcrwhjfcrhfw",
//         },
//       );
//       if (response.statusCode == 200) {
//         myDatum = CartResponse.fromJson(response.data);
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
//
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:pharmacy_application/model/dio_packege.dart';
import 'package:pharmacy_application/ui/cart/model_add_cart.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProviderAddCart with ChangeNotifier {
  bool loader = false;
  bool hasError = false;
  CartResponse? myDatum;

  Future<void> postData(BuildContext context, int productId) async {
    try {
      loader = true;
      notifyListeners();
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      Response response = await dio().post(
        'cart/items',

        data: {
          "product_id": productId,
          "quantity": 1,
          "unit_type": "box",
          "device_token": "cascnasjcnksancxnacjknfcrwhjfcrhfw",
        },
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
            //  "device_token": "cascnasjcnksancxnacjknfcrwhjfcrhfw",
          },
        ),
      );

      if (response.statusCode == 200) {
        myDatum = CartResponse.fromJson(response.data);
        print("ADD CART RESPONSE = ${response.data}");
        print(response.data);

        notifyListeners();
      } else {
        hasError = true;
        notifyListeners();
      }
    } catch (e) {
      hasError = true;
      notifyListeners();
    } finally {
      loader = false;
      notifyListeners();
    }
  }
}
