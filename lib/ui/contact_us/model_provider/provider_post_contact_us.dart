import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pharmacy_application/model/dio_packege.dart';
import 'package:pharmacy_application/ui/contact_us/model_provider/model_post_contact_us.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProviderPostContactUs with ChangeNotifier {
  bool loader = false;
  bool hasError = false;
  ContactUsResponse? myDatum;
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController message = TextEditingController();

  Future<bool> postData(BuildContext context, File? attachment) async {
    if (name.text.trim().isEmpty ||
        email.text.trim().isEmpty ||
        phone.text.trim().isEmpty ||
        message.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill in all required fields."),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }

    try {
      loader = true;
      hasError = false;
      notifyListeners();

      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");

      FormData formData = FormData.fromMap({
        "full_name": name.text,
        "email": email.text,
        "phone": phone.text,
        "message": message.text,
        if (attachment != null)
          "attachment": await MultipartFile.fromFile(
            attachment.path,
            filename: attachment.path.split('/').last,
          ),
      });

      Response response = await dio().post(
        'setting/contact-us',
        data: formData,
        options: Options(
          headers: {"Authorization": "Bearer $token", "Accept-Language": "en"},
        ),
      );

      myDatum = ContactUsResponse.fromJson(response.data);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Your message has been sent successfully."),
          backgroundColor: Colors.green,
        ),
      );

      name.clear();
      email.clear();
      phone.clear();
      message.clear();

      notifyListeners();
      return true;
    } on DioException catch (e) {
      hasError = true;

      String errorMessage = "Something went wrong.";

      if (e.response != null) {
        myDatum = ContactUsResponse.fromJson(e.response!.data);

        if (e.response!.data["message"] != null) {
          errorMessage = e.response!.data["message"].toString();
        }
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMessage), backgroundColor: Colors.red),
      );

      notifyListeners();
      return false;
    } finally {
      loader = false;
      notifyListeners();
    }
  }
}
