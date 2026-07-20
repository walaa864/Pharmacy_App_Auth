import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pharmacy_application/model/dio_packege.dart';
import 'package:pharmacy_application/ui/add_adress/model_provider_add_address/model_post_add_address.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProviderPatchAddAddress with ChangeNotifier {
  AddressResponse? myDatum;
  bool loader = false;
  bool hasError = false;
  Future<void> patchData(int id) async {
    try {
      loader = true;
      notifyListeners();
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");

      Response response = await dio().put(
        'addresses/$id',
        data: {
          {"name": ""},
        },
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );

      if (response.statusCode == 200) {
        myDatum = AddressResponse.fromJson(response.data);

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
