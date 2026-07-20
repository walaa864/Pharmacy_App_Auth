import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:pharmacy_application/ui/profile/custom_text_form_field_profile.dart';
import 'package:pharmacy_application/ui/profile/provider-profile_witout_icon.dart';
import 'package:provider/provider.dart';

class ProfileWithoutIcon extends StatelessWidget {
  const ProfileWithoutIcon({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProviderprofileWitoutIcon>(context);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            size: 15,
            Icons.arrow_back_ios_new_rounded,
            color: PrimaryColor().secondaryColor,
          ),
        ),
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
            SizedBox(height: CustomSizes.customH(context) * 0.08),
            CustomTextFormFieldProfile(
              controller: provider.profileName,
              enabled: true,
              keyboardType: TextInputType.name,
              fieldName: 'Full Name',
              hintText: provider.loader
                  ? 'loading'
                  : provider.myDatum?.data?.name ?? '',
            ),
            CustomTextFormFieldProfile(
              controller: provider.profileEmail,
              enabled: true,
              keyboardType: TextInputType.emailAddress,
              fieldName: 'Email',
              hintText: provider.loader
                  ? 'loading'
                  : provider.myDatum?.data?.email ?? '',
            ),
            CustomTextFormFieldProfile(
              controller: provider.profilePhone,
              enabled: true,
              keyboardType: TextInputType.phone,
              fieldName: 'Phone',
              hintText: provider.loader
                  ? 'loading'
                  : provider.myDatum?.data?.phone ?? '',
            ),
            TextButton(
              child: Text(
                'Add'.tr,
                style: TextStyle(
                  fontSize: 12,

                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              style: ButtonStyle(
                minimumSize: WidgetStateProperty.all<Size?>(
                  Size(
                    CustomSizes.customW(context) * 0.3,
                    CustomSizes.customH(context) * .05,
                  ),
                ),
                backgroundColor: WidgetStateProperty.all<Color?>(
                  Color(0xff22B935),
                ),
                shape: WidgetStateProperty.all<RoundedRectangleBorder?>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              onPressed: () {
                provider.putData(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
