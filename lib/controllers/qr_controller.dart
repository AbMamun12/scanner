import 'package:get/get.dart';

class QrController extends GetxController {
  var qrText = ''.obs;

  void updateQrText(String value) {
    qrText.value = value;
  }
}
