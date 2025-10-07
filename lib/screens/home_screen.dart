import 'package:flutter/material.dart';
import 'ocr_screen.dart';
import 'qr_screen.dart';
import 'saved_items_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('📱 Scanner Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.image),
              label: const Text('Image to Text (OCR)'),
              onPressed: () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (_) => const OcrScreen()));
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.qr_code),
              label: const Text('QR Code Scanner'),
              onPressed: () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (_) => const QrScreen()));
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.save),
              label: const Text('Saved Items'),
              onPressed: () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (_) => const SavedItemsScreen()));
              },
            ),
          ],
        ),
      ),
    );
  }
}
