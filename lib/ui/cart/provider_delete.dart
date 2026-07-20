// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:pharmacy_application/model/dio_packege.dart';
// import 'package:pharmacy_application/ui/cart/model_dalete.dart';

// class ProviderDelete with ChangeNotifier {
//   bool loader = false;
//   bool hasError = false;

//   DeleteCartResponse? myDatum;

//   Future<void> deleteData(
//     // BuildContext context,
//     int productId,
//     // int quantity,
//   ) async {
//     try {
//       loader = true;
//       notifyListeners();

//       Response response = await dio().delete(
//         'cart/items/$productId',
//         queryParameters: {"device_token": "cascnasjcnksancxnacjknfcrwhjfcrhfw"},
//       );

//       if (response.statusCode == 200) {
//         myDatum = DeleteCartResponse.fromJson(response.data);
//         notifyListeners();
//         print("DELETE DONE");
//       } else {
//         hasError = true;
//       }
//     } catch (e) {
//       hasError = true;
//       print(e);
//     } finally {
//       loader = false;
//       notifyListeners();
//     }
//   }
// }
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:pharmacy_application/model/dio_packege.dart';

import 'package:pharmacy_application/ui/cart/model_shopping_cart_complete.dart';

class ProviderDelete with ChangeNotifier {
  bool loader = false;
  bool hasError = false;

  GetCartResponse? myDatum;

  Future<void> deleteData(int productId) async {
    try {
      loader = true;
      hasError = false;
      notifyListeners();

      Response response = await dio().delete(
        'cart/items/$productId',
        queryParameters: {"device_token": "cascnasjcnksancxnacjknfcrwhjfcrhfw"},
      );
      print("DELETE RESPONSE = ${response.data}");

      if (response.statusCode == 200) {
        myDatum = GetCartResponse.fromJson(response.data);

        notifyListeners();

        print("DELETE DONE");
        print(myDatum!.data.items.length);
      } else {
        hasError = true;
        notifyListeners();
      }
    } catch (e) {
      hasError = true;
      notifyListeners();

      print(e);
    } finally {
      loader = false;
      notifyListeners();
    }
  }
}
