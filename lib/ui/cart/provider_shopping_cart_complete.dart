import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pharmacy_application/model/dio_packege.dart';
import 'package:pharmacy_application/ui/cart/model_shopping_cart_complete.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProviderShoppingCartComplete with ChangeNotifier {
  ProviderShoppingCartComplete() {
    getResponse();
  }

  bool loader = false;
  bool error = false;
  GetCartResponse? myDatum;
  Future<void> getResponse() async {
    try {
      loader = true;
      notifyListeners();
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      Response myResponse = await dio().get(
        'cart',
        queryParameters: {"device_token": "cascnasjcnksancxnacjknfcrwhjfcrhfw"},
        //  options: Options(headers: {"Authorization": "Bearer $token"}),
      );

      print(token);

      if (myResponse.statusCode == 200) {
        print(myResponse.data);
        // prefs.setString("token", myResponse.data["data"]["api_token"]);
        myDatum = GetCartResponse.fromJson(myResponse.data!);
        print(myResponse.data);
        notifyListeners();
      } else if (myResponse.statusCode == 404) {
        error = true;
        notifyListeners();
        print('error from else');
      }
    } catch (e, s) {
      error = true;
      notifyListeners();

      print('this error from catch is :$e');
      print(s);
    } finally {
      loader = false;
      notifyListeners();
    }
  }
}
