import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pharmacy_application/model/dio_packege.dart';
import 'package:pharmacy_application/ui/drawer/model_provider_about_us/model_about_us.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProviderGetAboutUs with ChangeNotifier {
  bool loader = false;
  bool error = false;
  AboutUsResponse? myDatum;
  Future<void> getResponse() async {
    try {
      loader = true;
      notifyListeners();
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      Response myResponse = await dio().get(
        'setting/about_us',
        options: Options(headers: {"Accept-Language": "en"}),
      );
      print(token);
      if (myResponse.statusCode == 200) {
        // prefs.setString("token", myResponse.data["data"]["api_token"]);
        myDatum = AboutUsResponse.fromJson(myResponse.data!);
        notifyListeners();
      } else if (myResponse.statusCode == 404) {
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
