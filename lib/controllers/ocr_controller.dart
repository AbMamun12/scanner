import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';
import '../utils/file_helper.dart';

class OcrController extends GetxController {
  var extractedText = ''.obs;
  final ImagePicker picker = ImagePicker();

  Future<void> pickImage(ImageSource source) async {
    final picked = await picker.pickImage(source: source);
    if (picked != null) {
      await extractText(File(picked.path));
    }
  }

  Future<void> extractText(File imageFile) async {
    final inputImage = InputImage.fromFile(imageFile);
    final textRecognizer = TextRecognizer();
    final RecognizedText recognizedText =
    await textRecognizer.processImage(inputImage);
    textRecognizer.close();

    extractedText.value = recognizedText.text;
  }

  Future<void> saveTextToFile() async {
    await FileHelper.saveText(extractedText.value);
    Get.snackbar("Saved", "Text saved successfully!",
        backgroundColor: Colors.green.shade100);
  }
}
