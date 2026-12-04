import 'package:beginner_v1dot1/ToDoListApp/Custom/CustomTodoView.dart';
import 'package:beginner_v1dot1/ToDoListApp/Provider/NewTodolistProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Todolistscreen extends StatelessWidget {
  const Todolistscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('To Do List')),
      body: Consumer<Newtodolistprovider>(
        builder: (context, value, child) {
          if (value.getTasksModel == null) {
            value.fetchTasks();
            return const Center(child: CircularProgressIndicator());
          }
          return Customtodoview(model: value.getTasksModel!.todoList ?? []);
        },
      ),
    );
  }
}
