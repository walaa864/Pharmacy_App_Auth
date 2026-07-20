import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pharmacy_application/model/dio_packege.dart';
import 'package:pharmacy_application/ui/my_points/model_provider/model_my_points.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProviderGetMyPoints with ChangeNotifier {
  bool loader = false;
  bool error = false;
  ApiResponse? myDatum;
  Future<void> getResponse() async {
    try {
      loader = true;
      notifyListeners();
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      Response myResponse = await dio().get(
        'my-points',
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      print(token);

      if (myResponse.statusCode == 200) {
        // prefs.setString("token", myResponse.data["data"]["api_token"]);
        myDatum = ApiResponse.fromJson(myResponse.data!);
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
