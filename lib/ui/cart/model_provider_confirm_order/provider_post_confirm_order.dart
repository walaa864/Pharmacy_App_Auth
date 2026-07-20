import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pharmacy_application/model/dio_packege.dart';
import 'package:pharmacy_application/ui/cart/model_provider_confirm_order/model_post_confirm_order.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProviderPostConfirmOrder with ChangeNotifier {
  bool loader = false;
  bool hasError = false;
  OrderResponse? myDatum;

  Future<void> postData(int addressId) async {
    try {
      loader = true;
      notifyListeners();
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      print("sending order with address: $addressId");
      print("token: $token");
      Response response = await dio().post(
        'orders',
        // queryParameters: {"device_token": "cascnasjcnksancxnacjknfcrwhjfcrhfw"},
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
            //  "device_token": "cascnasjcnksancxnacjknfcrwhjfcrhfw",
          },
        ),
        data: {
          "user_address_id": addressId,
          "note": "",
          "device_token": "cascnasjcnksancxnacjknfcrwhjfcrhfw",
        },
      );

      if (response.statusCode == 200) {
        myDatum = OrderResponse.fromJson(response.data);
        print(response.data);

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
