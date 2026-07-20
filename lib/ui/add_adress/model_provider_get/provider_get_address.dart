import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pharmacy_application/model/dio_packege.dart';
import 'package:pharmacy_application/ui/add_adress/model_provider_get/model_get_address.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProviderGetAddress with ChangeNotifier {
  bool loader = false;
  bool error = false;
  int? selectedDefaultId;
  GetAddressResponse? myDatum;
  void changeDefaultAddress(int id) {
    selectedDefaultId = id;
    notifyListeners();
  }

  Future<void> getResponse() async {
    try {
      loader = true;
      notifyListeners();
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      Response myResponse = await dio().get(
        'addresses',
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      print(token);

      if (myResponse.statusCode == 200) {
        // prefs.setString("token", myResponse.data["data"]["api_token"]);
        myDatum = GetAddressResponse.fromJson(myResponse.data!);
        for (var address in myDatum!.data) {
          if (address.isDefault == true) {
            selectedDefaultId = address.id;
            break;
          }
        }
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
