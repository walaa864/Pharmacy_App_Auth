import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pharmacy_application/model/dio_packege.dart';
import 'package:pharmacy_application/ui/profile/model_profile.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProviderLogOut with ChangeNotifier {
  ProviderLogOut() {
    getResponse();
  }
  bool loader = false;
  bool hasError = false;
  ProfileResponse? myDatum;
  TextEditingController profileName = TextEditingController();
  TextEditingController profileEmail = TextEditingController();
  Future<void> getResponse() async {
    try {
      loader = true;
      notifyListeners();
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      Response myResponse = await dio().get(
        'auth/me',
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer $token",
          },
        ),
      );
      print(token);

      if (myResponse.statusCode == 200) {
        // prefs.setString("token", myResponse.data["data"]["api_token"]);
        myDatum = ProfileResponse.fromJson(myResponse.data!);
        profileName.text = myDatum?.data?.name ?? '';
        profileEmail.text = myDatum?.data?.email ?? '';
        notifyListeners();
      } else if (myResponse.statusCode == 401) {
        print('error from else');
      }
    } catch (e) {
      hasError = true;
      notifyListeners();

      print('this error from catch :$e');
    } finally {
      loader = false;
      notifyListeners();
    }
  }

  Future<void> postData(BuildContext context) async {
    try {
      loader = true;
      notifyListeners();

      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      Response response = await dio().post(
        'auth/logout',

        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      if (response.statusCode == 200) {
        await prefs.remove("token");
        Navigator.pushNamed(context, '/login');
        print("loged out is success");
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
