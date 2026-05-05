import 'package:flutter/material.dart';
import 'package:pharmacy_application/colors/primary_color.dart';
import 'package:pharmacy_application/custom_text_button/custom_text_button.dart';
import 'package:pharmacy_application/custom_text_form_field/custom_text_form_field.dart';

class Regester extends StatefulWidget {
  @override
  State<Regester> createState() => _RegesterState();
}

class _RegesterState extends State<Regester> {
  bool isCheckBoxClicked = false;

  @override
  Widget build(BuildContext context) {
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
              width: MediaQuery.of(context).size.width * 0.9,

              child: Column(
                children: [
                  CustomTextFormField(
                    keyboardType: TextInputType.name,
                    hintText: 'Enter Your Name',
                    hintTextColor: Color(0xff898888),
                    icon: Icons.person_2_outlined,
                    iconColor: Color(0xff888787),
                  ),
                  SizedBox(height: 20),
                  CustomTextFormField(
                    keyboardType: TextInputType.emailAddress,
                    hintText: 'Enter Your Email',
                    hintTextColor: Color(0xff898888),
                    icon: Icons.email_outlined,
                    iconColor: Color(0xff888787),
                  ),
                  SizedBox(height: 20),
                  CustomTextFormField(
                    keyboardType: TextInputType.phone,
                    hintText: 'Enter Your Phone',
                    hintTextColor: Color(0xff898888),
                    icon: Icons.phone_android_rounded,
                    iconColor: Color(0xff888787),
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
                        'I agree with Privacy &Policy',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: PrimaryColor().primeryColor,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 10, bottom: 10),
                    child: CustomTextButton(
                      text: 'Register',
                      textColor: Color(0xffFFFFFF),
                      textfontSize: 18,
                      textfontWeight: FontWeight.w700,
                      sizeWidth: MediaQuery.of(context).size.width * 0.9,
                      sizeHight: 48,
                      buttonColor: PrimaryColor().primeryColor,
                      borderRadius: 8,
                      onPressed: () {},
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Already have account?  ',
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
                          'Login',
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
