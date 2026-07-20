import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pharmacy_application/model/dio_packege.dart';
import 'package:pharmacy_application/ui/sign_in/model_of_products.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProviderGetProducts with ChangeNotifier {
  ProviderGetProducts() {
    getResponse();
  }
  bool loader = false;
  bool error = false;
  ProductResponse? myDatum;
  void showMySnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: Duration(seconds: 1),
        backgroundColor: Colors.amber,
        content: Text('something error'),
      ),
    );
  }

  Future<void> getResponse() async {
    try {
      loader = true;
      notifyListeners();
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      Response myResponse = await dio().get(
        'products',
        // options: Options(headers: {"Accept-Language": "en"}),
        // queryParameters: {
        //   "category_id": "1",
        //   "q": "Brufen",
        //   "pageSize": "10",
        //   "skip": "0",
        // },
      );
      print(token);

      if (myResponse.statusCode == 200) {
        // prefs.setString("token", myResponse.data["data"]["api_token"]);
        myDatum = ProductResponse.fromJson(myResponse.data);
        notifyListeners();
      } else if (myResponse.statusCode == 401) {
        // showMySnackBar(context);
        print("there is something error");
      }
    } catch (e) {
      error = true;
      notifyListeners();
      print("this error from catch");
      //showMySnackBar(context);
    } finally {
      loader = false;
      notifyListeners();
    }
  }
}
