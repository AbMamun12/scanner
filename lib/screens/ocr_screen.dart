import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import '../controllers/saved_controller.dart';
import 'package:flutter/services.dart';

class OcrScreen extends StatelessWidget {
  const OcrScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final extractedText = ''.obs;
    final picker = ImagePicker();
    final savedController = Get.put(SavedController());

    Future<void> pickImage(ImageSource source) async {
      final picked = await picker.pickImage(source: source);
      if (picked != null) {
        final inputImage = InputImage.fromFile(File(picked.path));
        final textRecognizer = TextRecognizer();
        final recognizedText = await textRecognizer.processImage(inputImage);
        textRecognizer.close();
        extractedText.value = recognizedText.text;
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text("🖼️ Image to Text")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  icon: const Icon(Icons.camera_alt),
                  label: const Text("Camera"),
                  onPressed: () => pickImage(ImageSource.camera),
                ),
                ElevatedButton.icon(
                  icon: const Icon(Icons.photo_library),
                  label: const Text("Gallery"),
                  onPressed: () => pickImage(ImageSource.gallery),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Obx(() => SingleChildScrollView(
                child: SelectableText(
                  extractedText.value.isEmpty
                      ? "No text extracted yet"
                      : extractedText.value,
                  style: const TextStyle(fontSize: 16),
                ),
              )),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  icon: const Icon(Icons.copy),
                  label: const Text("Copy"),
                  onPressed: () {
                    if (extractedText.isNotEmpty) {
                      Clipboard.setData(ClipboardData(text: extractedText.value));
                      Get.snackbar("Copied", "Text copied to clipboard!");
                    }
                  },
                ),
                ElevatedButton.icon(
                  icon: const Icon(Icons.save),
                  label: const Text("Save"),
                  onPressed: () {
                    if (extractedText.isNotEmpty) {
                      savedController.addItem(extractedText.value);
                    }
                  },
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
