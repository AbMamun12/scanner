import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../controllers/saved_controller.dart';
import 'package:flutter/services.dart';

class QrScreen extends StatelessWidget {
  const QrScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final qrText = ''.obs;
    final savedController = Get.put(SavedController());

    return Scaffold(
      appBar: AppBar(title: const Text("🔳 QR Code Scanner")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              SizedBox(
                height: 300,
                child: MobileScanner(
                  onDetect: (capture) {
                    final List<Barcode> barcodes = capture.barcodes;
                    for (final barcode in barcodes) {
                      qrText.value = barcode.rawValue ?? '';
                    }
                  },
                ),
              ),
              const SizedBox(height: 20),
              Obx(() => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SelectableText(
                    qrText.value.isEmpty
                        ? "No QR code scanned yet"
                        : qrText.value,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.copy),
                    label: const Text("Copy"),
                    onPressed: () {
                      if (qrText.isNotEmpty) {
                        Clipboard.setData(ClipboardData(text: qrText.value));
                        Get.snackbar("Copied", "QR text copied!");
                      }
                    },
                  ),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.save),
                    label: const Text("Save"),
                    onPressed: () {
                      if (qrText.isNotEmpty) {
                        savedController.addItem(qrText.value);
                      }
                    },
                  ),
                ],
              ))
            ],
          ),
        ),
      ),
    );
  }
}
