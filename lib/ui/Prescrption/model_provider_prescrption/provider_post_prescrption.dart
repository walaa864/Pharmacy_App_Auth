import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pharmacy_application/model/dio_packege.dart';
import 'package:pharmacy_application/ui/Prescrption/model_provider_prescrption/model_prescrption.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProviderPostPrescrption with ChangeNotifier {
  bool loader = false;
  bool hasError = false;
  UploadResponse? myDatum;
  Future<void> postData(File image, String description) async {
    try {
      loader = true;
      notifyListeners();

      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");

      String fileName = image.path.split('/').last;

      FormData formData = FormData.fromMap({
        "image": await MultipartFile.fromFile(image.path, filename: fileName),
        "description": description,
      });

      Response response = await dio().post(
        'prescriptions',
        data: formData,
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
            "Content-Type": "multipart/form-data",
          },
        ),
      );

      if (response.statusCode == 200) {
        myDatum = UploadResponse.fromJson(response.data);
        print("PRESCRIPTION POST DONE");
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
