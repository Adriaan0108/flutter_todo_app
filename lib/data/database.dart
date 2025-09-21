import 'package:hive_flutter/hive_flutter.dart';

class TodoDatabase {
  List toDoList = [];

  final box = Hive.box('todoBox');

  void createInitialData() {}

  void loadData() {
    toDoList = box.get("");
  }

  void updateDatabase() {}
}
