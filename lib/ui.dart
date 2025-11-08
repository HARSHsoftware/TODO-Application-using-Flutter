import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:hive/hive.dart';
import 'package:hive_todo/hive_db.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  TextEditingController task_Controller = TextEditingController();
  @override
  void initState() {
    if (mybox.get("todos") == null) {
      print("No Task You have yet");
    } else {
      obj.loaddata();
    }

    super.initState();
  }

  final mybox = Hive.box("todos");
  todoapp obj = todoapp();

  void save() {
    if (task_Controller.text.isNotEmpty) {
      setState(() {
        obj.todolist.add([task_Controller.text, false]);
        task_Controller.clear();
      });

      Navigator.pop(context);
      obj.updatedata();
    }
  }

  void checkbox(bool? value, int index) {
    setState(() {
      obj.todolist[index][1] = !obj.todolist[index][1];
    });
    obj.updatedata();
  }

  void create_task() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color.fromARGB(255, 10, 50, 97),
        content: SizedBox(
          height: 160,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: task_Controller,
                decoration: InputDecoration(
                  hintText: "Add your task ",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(150),
                  ),
                ),
              ),
              SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MaterialButton(
                    onPressed: save,
                    color: Colors.white,

                    child: Text("Save"),
                  ),
                  SizedBox(width: 50),

                  MaterialButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    color: Colors.white,

                    child: Text("Cancel"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        onPressed: () {
          create_task();
        },
        child: const Icon(Icons.add, color: Colors.black),
      ),

      body: obj.todolist.isEmpty
          ? Center(
              child: Text(
                "No Task You have yet",
                style: TextStyle(
                  fontFamily: "FontMain",
                  fontSize: 30,
                  color: Colors.white,
                ),
              ),
            )
          : Padding(
              padding: const EdgeInsets.only(top: 15),
              child: ListView.builder(
                itemCount: obj.todolist.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(
                      top: 20,
                      right: 20,
                      left: 20,
                    ),

                    child: Slidable(
                      endActionPane: ActionPane(
                        motion: StretchMotion(),
                        children: [
                          SlidableAction(
                            onPressed: (context) {
                              setState(() {
                                obj.todolist.removeAt(index);
                              });
                              obj.updatedata();
                            },
                            icon: Icons.delete,
                            backgroundColor: Colors.red,
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ],
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 78, 103, 115),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: Checkbox(
                                value: obj.todolist[index][1],
                                onChanged: (value) {
                                  checkbox(value, index);
                                },
                                activeColor: Colors.black,
                              ),
                            ),
                            Expanded(
                              flex: 7,
                              child: Text(
                                obj.todolist[index][0],
                                style: TextStyle(
                                  decoration: obj.todolist[index][1]
                                      ? TextDecoration.lineThrough
                                      : null,
                                  color: obj.todolist[index][1]
                                      ? Colors.red
                                      : Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: "FontMain",
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
