import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pharmacy_application/model/dio_packege.dart';
import 'package:pharmacy_application/ui/bottom_navigation_bar/favourites/model_favourite.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProviderFavourite with ChangeNotifier {
  bool loader = false;
  bool error = false;
  ProductsResponse? myDatum;
  Future<void> getResponse() async {
    try {
      loader = true;
      notifyListeners();
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      Response myResponse = await dio().get(
        'favourites',
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      print(token);

      if (myResponse.statusCode == 200) {
        // prefs.setString("token", myResponse.data["data"]["api_token"]);
        myDatum = ProductsResponse.fromJson(myResponse.data!);
        notifyListeners();
      } else if (myResponse.statusCode == 401) {
        print('error from else');
      }
    } catch (e) {
      error = true;
      notifyListeners();

      print('this error is :$e');
    } finally {
      loader = false;
      notifyListeners();
    }
  }
}
