import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:pharmacy_application/ui/custom_text_button/custom_text_button.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/custom_text_form_field/custom_text_form_field.dart';
import 'package:pharmacy_application/ui/regester/provider_register.dart';
import 'package:pharmacy_application/ui/sign_in/provider_controller.dart';
import 'package:provider/provider.dart';

class Regester extends StatefulWidget {
  @override
  State<Regester> createState() => _RegesterState();
}

class _RegesterState extends State<Regester> {
  bool isCheckBoxClicked = false;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProviderRegister>(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                top: 108,
                left: 49,
                right: 49,
                bottom: 19,
              ),
              child: AspectRatio(
                aspectRatio: 276 / 276,
                child: Image.asset('assets/image 4.png'),
              ),
            ),
            Container(
              width: CustomSizes.customW(context) * 0.9,
              child: Column(
                children: [
                  CustomTextFormField(
                    controller: provider.registerName,
                    keyboardType: TextInputType.name,
                    hintText: 'Enter Your Name'.tr,
                    hintTextColor: Color(0xff898888),
                    suffixIcon: Icon(
                      Icons.person_2_outlined,
                      color: Color(0xff888787),
                    ),
                    borderSideColor: Color(0xff898888),
                  ),
                  SizedBox(height: 20),

                  CustomTextFormField(
                    controller: provider.registerEmail,
                    keyboardType: TextInputType.emailAddress,
                    hintText: 'Enter Your Email'.tr,
                    hintTextColor: Color(0xff898888),
                    suffixIcon: Icon(
                      Icons.email_outlined,
                      color: Color(0xff888787),
                    ),
                    borderSideColor: Color(0xff898888),
                  ),
                  SizedBox(height: 20),

                  CustomTextFormField(
                    controller: provider.registerPhone,
                    keyboardType: TextInputType.phone,
                    hintText: 'Enter Your Phone'.tr,
                    hintTextColor: Color(0xff898888),
                    suffixIcon: Icon(
                      Icons.phone_android_rounded,
                      color: Color(0xff888787),
                    ),
                    borderSideColor: Color(0xff898888),
                  ),

                  Row(
                    children: [
                      Checkbox(
                        value: isCheckBoxClicked,
                        onChanged: (bool? value) {
                          setState(() {
                            isCheckBoxClicked = value!;
                          });
                        },
                      ),
                      Text(
                        'I agree with Privacy &Policy'.tr,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: PrimaryColor().primeryColor,
                        ),
                      ),
                    ],
                  ),

                  if (provider.authinticate == true)
                    Text(
                      'you are already authenticate please login'.tr,
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                  if (provider.hasError)
                    Text(
                      'you register is failed'.tr,
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                  Padding(
                    padding: const EdgeInsets.only(top: 10, bottom: 10),
                    child: CustomTextButton(
                      text: 'Register'.tr,
                      textColor: Color(0xffFFFFFF),
                      textfontSize: 18,
                      textfontWeight: FontWeight.w700,
                      sizeWidth: MediaQuery.of(context).size.width * 0.9,
                      sizeHight: 48,
                      buttonColor: PrimaryColor().primeryColor,
                      borderRadius: 8,
                      onPressed: () {
                        provider.postData(context);
                      },
                    ),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Already have account?'.tr,
                        style: TextStyle(
                          color: Color(0xff898888),
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          'Login'.tr,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: PrimaryColor().primeryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
