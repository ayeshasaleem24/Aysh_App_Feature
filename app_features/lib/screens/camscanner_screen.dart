import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class CamScannerScreen extends StatefulWidget {
  @override
  State<CamScannerScreen> createState() => _CamScannerScreenState();
}

class _CamScannerScreenState extends State<CamScannerScreen> {
  XFile? image;

  pickImage() async {
    final picker = ImagePicker();
    image = await picker.pickImage(source: ImageSource.camera);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("CamScanner")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: pickImage, child: Text("Scan Document")),

            if (image != null) Image.file(File(image!.path), height: 200),
          ],
        ),
      ),
    );
  }
}
