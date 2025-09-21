import 'package:flutter/material.dart';
import 'package:flutter_todo_app/components/todo_tile.dart';
import 'package:flutter_todo_app/components/dialog_task.dart';
import 'package:flutter_todo_app/data/database.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<HomePage> {
  final box = Hive.box('todoBox');
  TodoDatabase db = TodoDatabase();

  // @override
  // void initState() {

  //   super.initState();
  // }

  final controller = TextEditingController();

  void checkBoxChanged(bool? value, int index) {
    setState(() {
      db.toDoList[index][1] = !db.toDoList[index][1];
    });
  }

  void saveNewTask(String taskName) {
    setState(() {
      db.toDoList.add([taskName, false]);
    });
  }

  void saveEditedTask(int index, String newTaskName) {
    setState(() {
      db.toDoList[index][0] = newTaskName; // update the task name
    });
  }

  void deleteTask(int index) {
    setState(() {
      db.toDoList.removeAt(index);
    });
  }

  void createNewTask() {
    showDialog(
        context: context,
        builder: (context) {
          return DialogTask(
            onSave: (taskName) {
              if (taskName.trim().isNotEmpty) {
                saveNewTask(taskName);
                Navigator.of(context).pop();
              }
            },
            onCancel: () => Navigator.of(context).pop(),
          );
        });
  }

  void editTask(int index) {
    showDialog(
      context: context,
      builder: (context) => DialogTask(
        initialTaskName: db.toDoList[index][0], // pre-fill old name
        onSave: (newTaskName) {
          if (newTaskName.trim().isNotEmpty) {
            saveEditedTask(index, newTaskName);
            Navigator.of(context).pop();
          }
        },
        onCancel: () => Navigator.of(context).pop(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 1, 58, 104),
      // appBar: AppBar(
      //   title: const Text("To Do"),
      // ),
      floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.orange,
          onPressed: createNewTask,
          child: Icon(Icons.add)),
      body: ListView.builder(
        itemCount: db.toDoList.length,
        itemBuilder: (context, index) {
          return TodoTile(
            taskName: db.toDoList[index][0],
            taskCompleted: db.toDoList[index][1],
            onChanged: (value) => checkBoxChanged(value, index),
            onEdit: () => editTask(index),
            onDelete: () => deleteTask(index),
          );
        },
      ),
    );
  }
}
