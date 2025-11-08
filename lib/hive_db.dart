import 'package:hive/hive.dart';

class todoapp {
  List todolist = [];
  final mybox = Hive.box("todos");

  void updatedata() {
    mybox.put("todos", todolist);
  }

  void loaddata() {
    todolist = mybox.get("todos", defaultValue: []);
  }
}
