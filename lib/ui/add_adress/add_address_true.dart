import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/add_adress/custom_stepper.dart';
import 'package:pharmacy_application/ui/add_adress/model_provider_add_address/provider_post_add_address.dart';
import 'package:pharmacy_application/ui/add_adress/model_provider_get/provider_get_address.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:pharmacy_application/ui/profile/custom_text_form_field_profile.dart';
import 'package:provider/provider.dart';

class AddAddressTrue extends StatelessWidget {
  const AddAddressTrue({super.key});

  @override
  Widget build(BuildContext context) {
    final addAddressProvider = Provider.of<ProviderPostAddAddress>(context);
    final getAddAddressProvider = Provider.of<ProviderGetAddress>(context);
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
          'Add Address'.tr,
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
            SizedBox(height: CustomSizes.customH(context) * 0.05),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: CustomSizes.customW(context) * 0.05,
              ),
              child: Container(
                height: CustomSizes.customH(context) * .07,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Color(0xff22B93526),
                ),
                child: Row(
                  children: [
                    SizedBox(width: CustomSizes.customW(context) * 0.05),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: PrimaryColor().primeryColor,
                          width: 1.2,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(
                        Icons.add,
                        size: 15,
                        color: PrimaryColor().primeryColor,
                      ),
                    ),
                    SizedBox(width: CustomSizes.customW(context) * 0.03),
                    Text(
                      'Add new address'.tr,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: PrimaryColor().primeryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: CustomSizes.customH(context) * 0.04),
            CustomTextFormFieldProfile(
              controller: addAddressProvider.type,
              fieldName: 'Type'.tr,
              hintText: 'Home,Office',
              enabled: true,
            ),
            CustomTextFormFieldProfile(
              controller: addAddressProvider.addressName,
              fieldName: 'Address Name'.tr,
              hintText: 'madentity',
              enabled: true,
            ),
            CustomTextFormFieldProfile(
              controller: addAddressProvider.area,
              fieldName: ' Area '.tr,
              hintText: 'madentity',
              enabled: true,
            ),
            CustomTextFormFieldProfile(
              controller: addAddressProvider.streetName,
              fieldName: ' Street Name '.tr,
              hintText: 'ahmed helmy',
              enabled: true,
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: CustomSizes.customW(context) * 0.05,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Location".tr,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff0A1624),
                    ),
                  ),

                  SizedBox(height: CustomSizes.customH(context) * 0.01),

                  Container(
                    height: CustomSizes.customH(context) * 0.07,
                    padding: EdgeInsets.symmetric(
                      horizontal: CustomSizes.customW(context) * 0.03,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xff22B93526),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xff22B93526)),
                    ),

                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        isExpanded: true,

                        hint: Text(
                          "Choose Location".tr,
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xff535353BD),
                          ),
                        ),

                        value: addAddressProvider.selectedLocation,

                        items: ["Mansoura", "Talkha", "Mit Ghamr"].map((
                          location,
                        ) {
                          return DropdownMenuItem<String>(
                            value: location,
                            child: Text(location),
                          );
                        }).toList(),

                        onChanged: (value) {
                          addAddressProvider.selectedLocation = value;

                          // مؤقتًا لحد ما نربطه بالـ API
                          if (value == "Mansoura") {
                            addAddressProvider.locationId = 1;
                          } else if (value == "Talkha") {
                            addAddressProvider.locationId = 2;
                          } else {
                            addAddressProvider.locationId = 3;
                          }

                          addAddressProvider.notifyListeners();
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            CustomTextFormFieldProfile(
              controller: addAddressProvider.phone,
              fieldName: 'Phone Number'.tr,
              hintText: '01032676344',
              enabled: true,
            ),
            FigmaStepperField(
              label: 'Building No.'.tr,
              controller: addAddressProvider.building_no,
            ),
            FigmaStepperField(
              label: 'Apartment No.'.tr,
              controller: addAddressProvider.apartment_no,
            ),
            TextButton(
              style: ButtonStyle(
                minimumSize: WidgetStateProperty.all<Size?>(
                  Size(
                    CustomSizes.customW(context) * 0.4,
                    CustomSizes.customW(context) * .01,
                  ),
                ),
                shape: WidgetStateProperty.all<RoundedRectangleBorder?>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                side: WidgetStateProperty.all<BorderSide>(
                  BorderSide(color: Color(0xff22B935)),
                ),
              ),
              onPressed: () async {
                await addAddressProvider.postData();

                if (!addAddressProvider.hasError) {
                  await getAddAddressProvider.getResponse();
                  Navigator.pushNamed(context, '/add_address_two');
                }
              },
              child: Text(
                'Add'.tr,
                style: TextStyle(
                  fontSize: 14,

                  fontWeight: FontWeight.w400,
                  color: Color(0xff22B935),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
