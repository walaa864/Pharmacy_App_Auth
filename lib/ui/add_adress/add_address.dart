import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';

class AddAddress extends StatelessWidget {
  const AddAddress({super.key});

  @override
  Widget build(BuildContext context) {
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
      body: Column(
        children: [
          SizedBox(height: CustomSizes.customH(context) * 0.05),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: CustomSizes.customW(context) * 0.05,
            ),
            child: InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/add_address_true');
              },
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
          ),
          SizedBox(height: CustomSizes.customH(context) * 0.3),
          Center(
            child: Text(
              'No Address'.tr,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w400,
                color: Color(0xff888787),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
