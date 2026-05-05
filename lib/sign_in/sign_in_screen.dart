import 'package:flutter/material.dart';
import 'package:pharmacy_application/colors/primary_color.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                height: 148,
                child: Column(
                  children: [
                    TextFormField(
                      keyboardType: TextInputType.numberWithOptions(),
                      decoration: InputDecoration(
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Color(0xff898888)),
                        ),
                        hint: Text(
                          'Enter Your Phone',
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
                      onPressed: () {},
                      child: Text(
                        'login',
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
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Container(
                        width: 236,
                        height: 22,
                        child: Row(
                          children: [
                            Text(
                              'Don’t have account? ',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            InkWell(
                              borderRadius: BorderRadius.circular(8),
                              onTap: () {
                                Navigator.of(context).pushNamed('/profile');
                              },
                              child: Text(
                                'Register Now',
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
