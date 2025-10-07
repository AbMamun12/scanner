import 'package:get/get.dart';
import 'package:hive/hive.dart';
import '../models/saved_item.dart';

class SavedController extends GetxController {
  final box = Hive.box<SavedItem>('saved_items');
  var items = <SavedItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadItems();
  }

  void loadItems() {
    items.value = box.values.toList();
  }

  void addItem(String content) {
    final item = SavedItem(content: content, createdAt: DateTime.now());
    box.add(item);
    loadItems();
    Get.snackbar("Saved", "Item added successfully!");
  }

  void updateItem(SavedItem item, String newContent) {
    item.content = newContent;
    item.save();
    loadItems();
  }

  void deleteItem(SavedItem item) {
    item.delete();
    loadItems();
  }
}
