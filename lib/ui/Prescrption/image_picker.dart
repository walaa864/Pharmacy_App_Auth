import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerss extends StatefulWidget {
  const ImagePickerss({super.key});

  @override
  State<ImagePickerss> createState() => _ImagePickerState();
}

class _ImagePickerState extends State<ImagePickerss> {
  final ImagePicker picker = ImagePicker();
  XFile? image;

  Future<void> pickImag(int type) async {
    image = await picker.pickImage(
      source: type == 0 ? ImageSource.gallery : ImageSource.camera,
    );

    if (image != null) {
      setState(() {});
      Navigator.pop(context, File(image!.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Choose Image")),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (image != null)
                Image.file(
                  File(image!.path),
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () => pickImag(0),
                child: Text("Choose from Gallery".tr),
              ),

              const SizedBox(height: 15),

              ElevatedButton(
                onPressed: () => pickImag(1),
                child: Text("Choose from Camera".tr),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
