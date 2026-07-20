import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pharmacy_application/model/dio_packege.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProviderRegister with ChangeNotifier {
  // ProviderRegister() {
  //   isAut();
  // }
  bool loader = false;
  bool hasError = false;
  bool? authinticate;
  TextEditingController registerName = TextEditingController();
  TextEditingController registerEmail = TextEditingController();
  TextEditingController registerPhone = TextEditingController();

  // Future<bool> isAuth() async {
  //   final SharedPreferences prefs = await SharedPreferences.getInstance();
  //   if (prefs.getString("token") != null) {
  //     return true;
  //   } else {
  //     return false;
  //   }
  // }

  // Future<void> isAut() async {
  //   bool authen = await isAuth();

  //   authinticate = authen;
  //   notifyListeners();
  // }

  Future<void> postData(BuildContext context) async {
    try {
      loader = true;
      notifyListeners();

      final SharedPreferences prefs = await SharedPreferences.getInstance();
      Response response = await dio().post(
        'auth/register',
        // options: Options(headers: {"Accept": "application/json"}),
        data: {
          "name": registerName.text,
          "email": registerEmail.text,
          "phone": registerPhone.text,
          "device_type": "ios",
          "device_token": "1234566evrnuixnrebiuerwbvynewnbvy",
        },
      );

      if (response.statusCode == 200) {
        prefs.setString("token", response.data["data"]["api_token"]);
        Navigator.of(context).pushReplacementNamed('/buttomNavigationBar');
      } else if (response.statusCode == 422) {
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
