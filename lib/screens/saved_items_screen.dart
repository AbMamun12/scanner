import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/saved_controller.dart';

class SavedItemsScreen extends StatelessWidget {
  const SavedItemsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SavedController());

    Future<void> confirmDelete(BuildContext context, dynamic item) async {
      bool confirmed = false;
      confirmed = await showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Confirm Delete"),
          content: const Text("Are you sure you want to delete this item?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text("Delete", style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
      );
      if (confirmed) {
        controller.deleteItem(item);
        Get.snackbar("Deleted", "Item deleted successfully!",
            backgroundColor: Colors.red.shade100);
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text("💾 Saved Items")),
      body: Obx(() {
        if (controller.items.isEmpty) {
          return const Center(child: Text("No items saved yet"));
        }
        return ListView.builder(
          itemCount: controller.items.length,
          itemBuilder: (context, index) {
            final item = controller.items[index];
            final textController = TextEditingController(text: item.content);
            return Card(
              margin: const EdgeInsets.all(8),
              child: ListTile(
                title: TextField(
                  controller: textController,
                  maxLines: null,
                  textInputAction: TextInputAction.done, // ✅ Done/ Tick button
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                  ),
                  onSubmitted: (newValue) {
                    // ✅ Keyboard Tick/save action
                    if (newValue.trim().isNotEmpty) {
                      controller.updateItem(item, newValue.trim());
                      FocusScope.of(context).unfocus(); // Keyboard hide
                    //  Get.snackbar("Saved", "Item updated successfully!");
                    }
                  },
                ),
                subtitle: Text(
                    "Created: ${item.createdAt.toLocal().toString().split('.')[0]}"),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => confirmDelete(context, item),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
