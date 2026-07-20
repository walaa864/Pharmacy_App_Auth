import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:image_picker/image_picker.dart';

class AttachmentPickerPage extends StatefulWidget {
  const AttachmentPickerPage({super.key});

  @override
  State<AttachmentPickerPage> createState() => _AttachmentPickerPageState();
}

class _AttachmentPickerPageState extends State<AttachmentPickerPage> {
  final ImagePicker picker = ImagePicker();

  Future<void> pickImage(ImageSource source) async {
    final XFile? image = await picker.pickImage(source: source);

    if (image != null) {
      Navigator.pop(context, File(image.path));
    }
  }

  Future<void> pickDocument() async {
    FilePickerResult? result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: [
        'jpg',
        'jpeg',
        'png',
        'pdf',
        'doc',
        'docx',
        'xls',
        'xlsx',
      ],
    );

    if (result != null && result.files.single.path != null) {
      Navigator.pop(context, File(result.files.single.path!));
    }
  }

  Widget buildButton({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton.icon(
          onPressed: onTap,
          icon: Icon(icon),
          label: Text(title),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Choose Attachment")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            buildButton(
              title: "Choose from Gallery".tr,
              icon: Icons.photo,
              onTap: () => pickImage(ImageSource.gallery),
            ),
            buildButton(
              title: "Choose from Camera".tr,
              icon: Icons.camera_alt,
              onTap: () => pickImage(ImageSource.camera),
            ),
            buildButton(
              title: "Choose Document".tr,
              icon: Icons.insert_drive_file,
              onTap: pickDocument,
            ),
          ],
        ),
      ),
    );
  }
}
