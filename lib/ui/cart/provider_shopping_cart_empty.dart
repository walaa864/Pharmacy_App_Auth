import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pharmacy_application/model/dio_packege.dart';
import 'package:pharmacy_application/ui/cart/model_shopping_cart.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProviderShoppingCartEmpty with ChangeNotifier {
  ProviderShoppingCartEmpty() {
    getResponse();
  }

  bool loader = false;
  bool error = false;
  CartResponse? myDatum;
  Future<void> getResponse() async {
    try {
      loader = true;
      notifyListeners();
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      Response myResponse = await dio().get(
        'cart',
        queryParameters: {
          "device_token": "cascnasjcnksancxnacj knfcrwhjfcrhfw",
        },
        //  options: Options(headers: {"Authorization": "Bearer $token"}),
      );

      print(token);

      if (myResponse.statusCode == 200) {
        // prefs.setString("token", myResponse.data["data"]["api_token"]);
        myDatum = CartResponse.fromJson(myResponse.data!);
      } else if (myResponse.statusCode == 404) {
        error = true;
        notifyListeners();
        print('error from else');
      }
    } catch (e) {
      error = true;
      notifyListeners();

      print('this error from catch is :$e');
    } finally {
      loader = false;
      notifyListeners();
    }
  }
}
