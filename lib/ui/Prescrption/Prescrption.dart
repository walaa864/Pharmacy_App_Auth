import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/Prescrption/image_picker.dart';
import 'package:pharmacy_application/ui/Prescrption/model_provider_prescrption/provider_post_prescrption.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:provider/provider.dart';

class Prescrption extends StatefulWidget {
  const Prescrption({super.key});

  @override
  State<Prescrption> createState() => _PrescrptionState();
}

class _PrescrptionState extends State<Prescrption> {
  //final int select_image;
  File? selectedImage;
  final TextEditingController descriptionController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final prescrptionProvider = Provider.of<ProviderPostPrescrption>(context);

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
          'Prescription'.tr,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: PrimaryColor().secondaryColor,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: CustomSizes.customW(context) * .04,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: CustomSizes.customH(context) * .04),
              Text(
                'Snap a picture of your medical prescription and upload it, and our expert team will accurately read it and provide you with clear information. Don’t worry about unclear handwriting or handwritten text—we’re here to help!'
                    .tr,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff898888),
                ),
              ),
              SizedBox(height: CustomSizes.customH(context) * .1),
              Center(
                child: InkWell(
                  onTap: () async {
                    final File? file = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ImagePickerss(),
                      ),
                    );

                    if (file != null) {
                      setState(() {
                        selectedImage = file;
                      });
                    }
                  },
                  child: selectedImage == null
                      ? Image.asset(
                          'assets/photo_2026-05-20_16-28-51.jpg',
                          width: 200,
                          height: 200,
                          fit: BoxFit.cover,
                        )
                      : Image.file(
                          selectedImage!,
                          width: 200,
                          height: 200,
                          fit: BoxFit.cover,
                        ),
                ),
              ),
              SizedBox(height: CustomSizes.customH(context) * .1),
              Text(
                'Description'.tr,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff0A1624),
                ),
              ),
              SizedBox(height: CustomSizes.customH(context) * .02),
              TextFormField(
                controller: descriptionController,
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
              SizedBox(height: CustomSizes.customH(context) * .04),
              Center(
                child: TextButton(
                  child: Text(
                    'Add Prescription'.tr,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  style: ButtonStyle(
                    minimumSize: WidgetStateProperty.all<Size?>(
                      Size(
                        CustomSizes.customW(context) * 0.5,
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
                  onPressed: () async {
                    if (selectedImage != null) {
                      await Provider.of<ProviderPostPrescrption>(
                        context,
                        listen: false,
                      ).postData(selectedImage!, descriptionController.text);

                      if (!context.mounted) return;

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Adding is success'.tr),
                          backgroundColor: Colors.green,
                        ),
                      );

                      setState(() {
                        selectedImage = null;
                        descriptionController.clear();
                      });
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Please select an image'.tr)),
                      );
                    }
                  },
                ),
              ),
              SizedBox(height: CustomSizes.customH(context) * .04),
            ],
          ),
        ),
      ),
    );
  }
}
