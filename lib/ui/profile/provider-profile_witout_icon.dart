import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pharmacy_application/model/dio_packege.dart';
import 'package:pharmacy_application/ui/profile/model_profile.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProviderprofileWitoutIcon with ChangeNotifier {
  ProviderprofileWitoutIcon() {
    getResponse();
  }
  bool loader = false;
  bool hasError = false;
  ProfileResponse? myDatum;
  TextEditingController profileName = TextEditingController();
  TextEditingController profileEmail = TextEditingController();
  TextEditingController profilePhone = TextEditingController();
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
        profilePhone.text = myDatum?.data?.phone ?? '';
        notifyListeners();
      } else if (myResponse.statusCode == 401) {
        print('error from else');
      }
    } catch (e) {
      hasError = true;
      notifyListeners();

      print('this error is :$e');
    } finally {
      loader = false;
      notifyListeners();
    }
  }

  Future<void> putData(BuildContext context) async {
    try {
      loader = true;
      notifyListeners();

      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      Response response = await dio().put(
        'auth/profile',
        data: {
          "name": profileName.text,
          "email": profileEmail.text,
          "phone": profilePhone.text,
        },
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      if (response.statusCode == 200) {
        // await getResponse();
        // notifyListeners();
        Navigator.pop(context, true);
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
