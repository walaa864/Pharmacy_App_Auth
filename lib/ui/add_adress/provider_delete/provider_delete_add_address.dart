import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pharmacy_application/model/dio_packege.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProviderDeleteAddAddress with ChangeNotifier {
  bool loader = false;
  bool hasError = false;
  Future<void> deleteData(int id) async {
    try {
      loader = true;
      notifyListeners();
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");

      Response response = await dio().delete(
        'addresses/$id',
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );

      if (response.statusCode == 200) {
        print("delete success!");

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
