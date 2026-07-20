import 'package:flutter/material.dart';
import 'package:pharmacy_application/ui/bottom_navigation_bar/custom_bottom_navigation_bar.dart';
import 'package:pharmacy_application/ui/sign_in/provider_controller.dart';
import 'package:pharmacy_application/ui/sign_in/sign_in_screen.dart';
import 'package:provider/provider.dart';

class AuthoWrapper extends StatelessWidget {
  const AuthoWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProviderController>(context);
    return provider.authinticate == true
        ? CustomBottomNavigationBar()
        : SignInScreen();
  }
}
