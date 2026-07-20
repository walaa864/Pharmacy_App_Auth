import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:pharmacy_application/ui/profile/custom_text_form_field_profile.dart';
import 'package:pharmacy_application/ui/profile/provider_profile.dart';
import 'package:pharmacy_application/ui/regester/provider_register.dart';
import 'package:provider/provider.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProviderProfile>(context);
    return Scaffold(
      appBar: AppBar(
        // leading: IconButton(
        //   onPressed: () {
        //     Navigator.pop(context);
        //   },
        //   icon: Icon(
        //     size: 15,
        //     Icons.arrow_back_ios_new_rounded,
        //     color: PrimaryColor().secondaryColor,
        //   ),
        // ),
        backgroundColor: PrimaryColor().primeryColor,
        title: Text(
          'Profile'.tr,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: PrimaryColor().secondaryColor,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(
                top: CustomSizes.customH(context) * 0.02,
                right: CustomSizes.customW(context) * 0.05,
                left: CustomSizes.customW(context) * 0.67,
              ),
              child: TextButton.icon(
                style: ButtonStyle(
                  shape: WidgetStateProperty.all<RoundedRectangleBorder?>(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10),
                    ),
                  ),
                  backgroundColor: WidgetStateProperty.all<Color>(
                    Color(0xff22B9351A),
                  ),
                ),
                onPressed: () async {
                  final result = await Navigator.of(
                    context,
                  ).pushNamed('/profile_without_icon');
                  if (result == true) {
                    provider.getResponse();
                  }
                },
                label: Row(
                  children: [
                    Icon(Icons.manage_accounts, color: Color(0xff22B935)),
                    Text(
                      'Edit profile'.tr,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff22B935),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            CustomTextFormFieldProfile(
              enabled: false,

              fieldName: 'Full Name',
              hintText: provider.loader
                  ? 'loading'
                  : provider.myDatum?.data?.name ?? '',
            ),
            CustomTextFormFieldProfile(
              enabled: false,

              fieldName: 'Email',
              hintText: provider.loader
                  ? 'loading'
                  : provider.myDatum?.data?.email ?? '',
            ),
            CustomTextFormFieldProfile(
              enabled: false,

              fieldName: 'Phone',
              hintText: provider.loader
                  ? 'loading'
                  : provider.myDatum?.data?.phone ?? '',
            ),
          ],
        ),
      ),
    );
  }
}
