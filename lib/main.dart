import 'package:flutter/material.dart';
import 'package:pharmacy_application/regester/regester.dart';
import 'package:pharmacy_application/sign_in/sign_in_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SignInScreen(),
      routes: {
        '/profile': (context) => Regester(),
        '/login': (context) => SignInScreen(),
      },
    );
  }
}
