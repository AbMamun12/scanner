import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:intl/intl.dart';

class FileHelper {
  static Future<void> saveText(String text) async {
    final dir = await getApplicationDocumentsDirectory();
    final folder = Directory("${dir.path}/ScannerFiles");
    if (!(await folder.exists())) {
      await folder.create(recursive: true);
    }

    String time = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
    final file = File("${folder.path}/scan_$time.txt");
    await file.writeAsString(text);
  }
}
