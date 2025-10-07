import 'package:hive/hive.dart';

part 'saved_item.g.dart';

@HiveType(typeId: 0)
class SavedItem extends HiveObject {
  @HiveField(0)
  String content;

  @HiveField(1)
  DateTime createdAt;

  SavedItem({required this.content, required this.createdAt});
}
