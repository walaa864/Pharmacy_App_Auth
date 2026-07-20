import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/drawer/model_provider_about_us/provider_get_about_us.dart';
import 'package:provider/provider.dart';

class TermsAndConditions extends StatelessWidget {
  const TermsAndConditions({super.key});

  @override
  Widget build(BuildContext context) {
    final getAboutUsProvider = Provider.of<ProviderGetAboutUs>(context);
    return Scaffold(
      appBar: AppBar(title: Text("Terms and Conditions".tr)),
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: CustomSizes.customW(context) * 0.05,
          ),
          child: Text(
            "${getAboutUsProvider.myDatum!.data}",
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w400,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
