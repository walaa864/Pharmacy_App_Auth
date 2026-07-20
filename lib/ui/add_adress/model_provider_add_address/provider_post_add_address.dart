import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pharmacy_application/model/dio_packege.dart';
import 'package:pharmacy_application/ui/add_adress/model_provider_add_address/model_post_add_address.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProviderPostAddAddress with ChangeNotifier {
  bool loader = false;
  bool hasError = false;
  AddressResponse? myDatum;
  TextEditingController type = TextEditingController();
  TextEditingController addressName = TextEditingController();
  TextEditingController area = TextEditingController();
  TextEditingController streetName = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController building_no = TextEditingController();
  TextEditingController apartment_no = TextEditingController();
  bool is_default = false;
  int? locationId;
  String? selectedLocation;

  Future<void> postData() async {
    try {
      loader = true;
      notifyListeners();
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");

      Response response = await dio().post(
        'addresses',
        options: Options(headers: {"Authorization": "Bearer $token"}),

        data: {
          "type": type.text,
          "name": addressName.text,
          "area": area.text,
          "street_name": streetName.text,
          "location_id": locationId,
          "building_no": building_no.text,
          "apartment_no": apartment_no.text,
          "phone": phone.text,
          "is_default": is_default,
        },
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
