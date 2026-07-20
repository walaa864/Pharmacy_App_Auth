import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/model/dio_packege.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:pharmacy_application/ui/sign_in/provider_controller.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignInScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final providerLogin = Provider.of<ProviderController>(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 108, left: 49, right: 49),
              child: AspectRatio(
                aspectRatio: 276 / 276,
                child: Image.asset('assets/image 4.png'),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(top: 61, left: 16, right: 16),
              child: Container(
                width: MediaQuery.of(context).size.width * 0.9,
                height: CustomSizes.customH(context) * .23,
                child: Column(
                  children: [
                    TextFormField(
                      controller: providerLogin.loginText,
                      keyboardType: TextInputType.numberWithOptions(),
                      decoration: InputDecoration(
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Color(0xff898888)),
                        ),
                        hint: Text(
                          'Enter Your Phone'.tr,
                          style: TextStyle(
                            color: Color(0xff898888),
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        suffixIcon: Icon(
                          Icons.phone_android_outlined,
                          size: 24,
                          color: Color(0xff888787),
                        ),
                        border: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 1.5,
                            color: Color(0xff888787),
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),

                    SizedBox(height: 10),

                    TextButton(
                      onPressed: () {
                        providerLogin.postData(context);
                      },
                      child: Text(
                        'login'.tr,
                        style: TextStyle(
                          color: Color(0xffFFFFFF),
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      style: ButtonStyle(
                        fixedSize: WidgetStateProperty.all<Size>(Size(343, 48)),
                        backgroundColor: WidgetStateProperty.all<Color>(
                          PrimaryColor().primeryColor,
                        ),
                        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),

                    if (providerLogin.hasError)
                      Text(
                        'this number is an unauthorized'.tr,
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),

                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Container(
                        width: 236,
                        height: 22,
                        child: Row(
                          children: [
                            Text(
                              'Don’t have account? '.tr,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            InkWell(
                              borderRadius: BorderRadius.circular(8),
                              onTap: () {
                                Navigator.of(context).pushNamed('/Register');
                              },
                              child: Text(
                                'Register Now'.tr,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: PrimaryColor().primeryColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
