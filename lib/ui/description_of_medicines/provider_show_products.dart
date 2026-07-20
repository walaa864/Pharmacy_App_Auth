import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pharmacy_application/model/dio_packege.dart';
import 'package:pharmacy_application/ui/description_of_medicines/model_show_products.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProviderShowProducts with ChangeNotifier {
  // ProviderShowProducts() {
  //   getResponse();
  // }

  bool loader = false;
  bool error = false;
  ProductDetailsResponse? myDatum;
  Future<void> getResponse(int productId) async {
    try {
      loader = true;
      notifyListeners();
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      Response myResponse = await dio().get(
        'products/$productId',
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      print(token);

      if (myResponse.statusCode == 200) {
        // prefs.setString("token", myResponse.data["data"]["api_token"]);
        myDatum = ProductDetailsResponse.fromJson(myResponse.data!);
        notifyListeners();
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
