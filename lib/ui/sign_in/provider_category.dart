import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pharmacy_application/model/dio_packege.dart';
import 'package:pharmacy_application/ui/sign_in/category_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProviderCategory with ChangeNotifier {
  ProviderCategory() {
    getResponse();
  }
  bool loader = false;
  bool error = false;
  CategoriesResponse? myDatum;
  Future<void> getResponse() async {
    try {
      loader = true;
      notifyListeners();
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      Response myResponse = await dio().get(
        'categories',
        queryParameters: {"pageSize": "15", "lang": "ar", "skip": "15"},
      );
      print(token);

      if (myResponse.statusCode == 200) {
        // prefs.setString("token", myResponse.data["data"]["api_token"]);
        myDatum = CategoriesResponse.fromJson(myResponse.data!);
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
