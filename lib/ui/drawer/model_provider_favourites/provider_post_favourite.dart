import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pharmacy_application/model/dio_packege.dart';
import 'package:pharmacy_application/ui/drawer/model_provider_favourites/model_favourite.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProviderPostFavourite with ChangeNotifier {
  bool loader = false;
  bool hasError = false;
  FavouriteResponse? myDatum;
  Future<void> postData(BuildContext context, int productId) async {
    try {
      loader = true;
      notifyListeners();
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      Response response = await dio().post(
        'favourites/toggle',
        data: {"product_id": productId},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      if (response.statusCode == 200) {
        myDatum = FavouriteResponse.fromJson(response.data);
        notifyListeners();
        print("POST DONE");
      } else {
        hasError = true;
      }
    } catch (e) {
      hasError = true;
      print(e);
    } finally {
      loader = false;
      notifyListeners();
    }
  }
}
