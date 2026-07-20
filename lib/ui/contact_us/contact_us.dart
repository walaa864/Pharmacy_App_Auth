import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/Prescrption/image_picker.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:pharmacy_application/ui/contact_us/image_picker.dart';
import 'package:pharmacy_application/ui/contact_us/model_provider/provider_post_contact_us.dart';
import 'package:pharmacy_application/ui/profile/custom_text_form_field_profile.dart';
import 'package:provider/provider.dart';

class ContactUs extends StatefulWidget {
  ContactUs({super.key});

  @override
  State<ContactUs> createState() => _ContactUsState();
}

class _ContactUsState extends State<ContactUs> {
  File? attachment;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProviderPostContactUs>(context);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: PrimaryColor().secondaryColor,
            size: 15,
          ),
        ),
        backgroundColor: PrimaryColor().primeryColor,
        title: Text(
          'Contact Us'.tr,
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: CustomSizes.customH(context) * 0.016),
            CustomTextFormFieldProfile(
              controller: provider.name,
              fieldName: 'Full Name',
              hintText: 'Enter your Name',
              enabled: true,
              keyboardType: TextInputType.name,
            ),
            CustomTextFormFieldProfile(
              controller: provider.email,
              fieldName: 'Email',
              hintText: 'Enter Your Email',
              enabled: true,
              keyboardType: TextInputType.emailAddress,
            ),
            CustomTextFormFieldProfile(
              controller: provider.phone,
              fieldName: 'Phone',
              hintText: '+20 xxxxxxxxxx',
              enabled: true,
              keyboardType: TextInputType.phone,
            ),
            SizedBox(height: CustomSizes.customH(context) * .008),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: CustomSizes.customW(context) * .05,
              ),

              child: Text(
                'Write Message'.tr,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff0A1624),
                ),
              ),
            ),
            SizedBox(height: CustomSizes.customH(context) * .008),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: CustomSizes.customW(context) * .05,
              ),

              child: Card(
                child: TextFormField(
                  controller: provider.message,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: 'xxxxxxxx',
                    hintStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff535353BD),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Color(0xff22B93526)),
                    ),

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Color(0xff22B93526)),
                    ),

                    filled: true,
                    fillColor: Color(0xff22B93526),
                  ),
                ),
              ),
            ),
            SizedBox(height: CustomSizes.customH(context) * .016),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: CustomSizes.customW(context) * .05,
              ),

              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                color: Color(0xff22B93526),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: CustomSizes.customW(context) * .04,
                      ),

                      child: Text(
                        'Attachment  image or document'.tr,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff535353BD),
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AttachmentPickerPage(),
                          ),
                        );

                        if (result != null) {
                          setState(() {
                            attachment = result as File;
                          });
                        }
                      },
                      icon: Icon(Icons.attach_file, color: Color(0xff535353BD)),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: CustomSizes.customH(context) * .08),
            Center(
              child: TextButton(
                child: Text(
                  'Send'.tr,
                  style: TextStyle(
                    fontSize: 18,

                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                style: ButtonStyle(
                  minimumSize: WidgetStateProperty.all<Size?>(
                    Size(
                      CustomSizes.customW(context) * 0.88,
                      CustomSizes.customH(context) * .07,
                    ),
                  ),
                  backgroundColor: WidgetStateProperty.all<Color?>(
                    Color(0xff22B935),
                  ),
                  shape: WidgetStateProperty.all<RoundedRectangleBorder?>(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                onPressed: () {
                  provider.postData(context, attachment);
                },
              ),
            ),
            if (attachment != null)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                child: Text(
                  attachment!.path.split('/').last,
                  style: const TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            SizedBox(height: CustomSizes.customH(context) * .04),
          ],
        ),
      ),
    );
  }
}
