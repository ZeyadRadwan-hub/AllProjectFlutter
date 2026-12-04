import 'package:beginner_v1dot1/ToDoListApp/Model/ToDoListModel.dart';
import 'package:beginner_v1dot1/ToDoListApp/Services/ToDoListServices.dart';
import 'package:flutter/material.dart';

class Newtodolistprovider extends ChangeNotifier {
  Todolistmodel? getTasksModel;
  Todolistmodel? createTasksModel;
  Todolistmodel? editTasksModel;
  Todolistmodel? deleteTasksModel;

  Future fetchTasks() async {
    getTasksModel = await Todolistservices.getTasks();
    notifyListeners();
  }

  Future postTasks({required String title}) async {
    createTasksModel = await Todolistservices.createTask(title: title);

    if (createTasksModel!.status == true) {
      await fetchTasks();
    }
  }

  Future putTasks({required int id, required String title}) async {
    editTasksModel = await Todolistservices.updateTask(id: id, title: title);

    if (editTasksModel!.status == true) {
      await fetchTasks();
    }
  }

  Future deleteTasks({required int id}) async {
    deleteTasksModel = await Todolistservices.deleteTask(id: id);

    if (deleteTasksModel!.status == true) {
      await fetchTasks();
    }
  }
}
