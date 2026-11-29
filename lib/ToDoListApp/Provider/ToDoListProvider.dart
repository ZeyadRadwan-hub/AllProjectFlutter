import 'package:beginner_v1dot1/ToDoListApp/Model/ActionTaskModel.dart';
import 'package:beginner_v1dot1/ToDoListApp/Model/TaskModel.dart';
import 'package:beginner_v1dot1/ToDoListApp/Services/ToDoListServices.dart';
import 'package:flutter/material.dart';

class Todolistprovider extends ChangeNotifier {
  TaskModel? taskModel;
  ActionTaskModel? createModel;
  ActionTaskModel? updateModel;
  ActionTaskModel? deleteModel;

  Future fetchdata() async {
    taskModel = await Todolistservices.getdata();
    notifyListeners();
  }

  Future createObject({required String title, String? description}) async {
    createModel = await Todolistservices.createData(
      title: title,
      description: description,
    );
    notifyListeners();
  }

  Future updateObject({
    required int id,
    required String title,
    String? description,
  }) async {
    updateModel = await Todolistservices.updateData(id: id, title: title);
    notifyListeners();
  }

  Future deleteObject({required int id}) async {
    deleteModel = await Todolistservices.deleteData(id: id);
    notifyListeners();
  }
}
